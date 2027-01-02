#!/bin/bash
set -euo pipefail
#####################################################################
# Author    : Erik Dubois
# Website   : https://kiroproject.be
#####################################################################
#
#   DO NOT JUST RUN THIS. EXAMINE AND JUDGE. RUN AT YOUR OWN RISK.
#
#   Purpose:
#   Fail-safe cleanup for an interrupted ISO build. mkarchiso leaves
#   bind-mounts (dev/proc/sys/run/tmp/pts/shm/efivars) live under the
#   work dir when a build is stopped or crashes; stacked broken mounts
#   block the next build, jam the file manager, and can freeze the box.
#   This stops what the build left running (pacman, mksquashfs) and
#   unmounts everything still mounted under the work dir.
#
#     unmount-build.sh check   list leftover build processes and stale
#                              mounts (read-only, no root);
#                              exit 0 = none, 1 = some.
#     unmount-build.sh clean   stop those processes, then lazily unmount
#                              deepest-first. Run as root (the GUI calls
#                              it via pkexec).
#
#   Why: the GUI's Stop button only SIGTERMs the build — the mounts it
#   leaves behind were what wedged the system, and pacstrap's pacman runs
#   in its own PID namespace, so it went on as root after a Stop.
#   build-the-iso.sh calls this script, and derives
#   the work dir the same way; this helper reuses that derivation so the
#   CLI, the GUI Stop handler, and the pre-flight check all agree on what
#   to clean.
#
#   NOTE: deliberately off-template (no colours / on_error / main), a
#   lean sibling of host-prep-run.sh. See Kiro-HQ/TEMPLATE_EXCLUSIONS.md.
#
#####################################################################

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"

# Resolve the invoking user's home even under pkexec (where $HOME is root's),
# so build_location=home points at the real work dir, not /root/kiro-build.
if [[ -n "${PKEXEC_UID:-}" ]]; then
    user_home="$(getent passwd "${PKEXEC_UID}" | cut -d: -f6)"
elif [[ -n "${SUDO_USER:-}" ]]; then
    # Under plain `sudo`, $HOME is root's — resolve the invoking user's home so
    # buildFolder points at /home/<user>/kiro-build, not /root/kiro-build.
    user_home="$(getent passwd "${SUDO_USER}" | cut -d: -f6)"
else
    user_home="${HOME}"
fi

# Derive buildFolder exactly like build-the-iso.sh (build_location decides
# whether work sits next to the clone or under $HOME). Default matches the
# canonical build.conf.defaults in case the gitignored build.conf is absent.
build_location="home"
[[ -f "${SCRIPT_DIR}/build.conf.defaults" ]] && source "${SCRIPT_DIR}/build.conf.defaults"
[[ -f "${SCRIPT_DIR}/build.conf" ]] && source "${SCRIPT_DIR}/build.conf"
if [[ "${build_location}" == "local" ]]; then
    buildFolder="$(cd -- "${REPO_DIR}/.." && pwd)/kiro-build"
else
    buildFolder="${user_home}/kiro-build"
fi

list_stale_mounts() {
    [[ -d "${buildFolder}" ]] || return 0
    findmnt -rno TARGET 2>/dev/null \
        | awk -v b="${buildFolder}" 'index($0, b"/") == 1 || $0 == b' | sort -r
}

# Root processes of an interrupted build, as "PID name". Only the tools mkarchiso
# starts, and only with the work dir in their command line: a root shell or editor
# that has a file of the work dir open is not ours to kill.
list_build_processes() {
    local pid name args
    while read -r pid name; do
        case "${name}" in
            mkarchiso|pacstrap|unshare|pacman|mksquashfs|mkfs.erofs|xorriso) ;;
            *) continue ;;
        esac
        # The space at the end also makes a work dir that is the last argument match.
        args="$(tr '\0' ' ' 2>/dev/null <"/proc/${pid}/cmdline" || true) "
        if [[ "${args}" == *"${buildFolder}/"* || "${args}" == *"${buildFolder} "* ]]; then
            echo "${pid} ${name}"
        fi
    done < <(ps -U root -o pid=,comm=)
}

stop_build_processes() {
    local signal pid name _try
    for signal in TERM KILL; do
        while read -r pid name; do
            [[ -n "${pid}" ]] || continue
            echo "Stopping leftover build process: ${name} (${pid}, SIG${signal})"
            kill "-${signal}" "${pid}" 2>/dev/null || true
        done < <(list_build_processes)
        for _try in {1..10}; do
            [[ -n "$(list_build_processes)" ]] || return 0
            sleep 0.3
        done
    done
}

mode="${1:-clean}"
case "${mode}" in
    check)
        leftovers="$(list_build_processes; list_stale_mounts)"
        [[ -n "${leftovers}" ]] && echo "${leftovers}"
        [[ -z "${leftovers}" ]]   # exit 0 when clean, 1 when something remains
        ;;
    clean)
        if [[ ${EUID} -ne 0 ]]; then
            echo "unmount-build.sh clean must run as root (use sudo or pkexec)" >&2
            exit 1
        fi
        # Before the unmounts: a pacman that still runs would go on writing in the work dir.
        stop_build_processes
        while read -r target; do
            [[ -n "${target}" ]] || continue
            echo "Unmounting stale build mount: ${target}"
            umount -R -l "${target}" 2>/dev/null || umount -l "${target}" 2>/dev/null || true
        done < <(list_stale_mounts)
        # Verify rather than trust: re-list and fail loudly if anything survived,
        # so a partial/blocked cleanup can never masquerade as success.
        remaining="$(list_build_processes; list_stale_mounts)"
        if [[ -n "${remaining}" ]]; then
            echo "ERROR: processes or mounts still present after cleanup:" >&2
            echo "${remaining}" >&2
            exit 1
        fi
        echo "Build-mount cleanup done."
        ;;
    *)
        echo "usage: $(basename "$0") {check|clean}" >&2
        exit 1
        ;;
esac
