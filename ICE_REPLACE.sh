#!/bin/bash
set -ux
# Run REPLACE ICE STATES for ICs
export dtg=${1:-2024060100}
export IC_SRC=${2:-GFS}
export TOPDIR=${PWD}
export SCRIPT_DIR=${TOPDIR}/SCRIPTS
source ${TOPDIR}/MACHINE/config.sh
source ${TOPDIR}/SCRIPTS/defaults.sh

if [[ ${IC_SRC} == "GFS" ]]; then
    members=$( ls ${dir_inc_ice%/mem000*}/mem*/analysis/ice/*.nc | grep -oP '(?<=mem)\d{3}')
else
    members="000"
fi

for mem in ${members}; do
    export NNENS=${mem}
    JOB_NAME=ICE.MEM${mem}.${dtg}
    WALLTIME="08:00:00"
    BACKGROUND_JOB=F
    source ${TOPDIR}/MACHINE/config.sh
    echo "${JOB_NAME}"
    if [[ ${BATCH_SYSTEM} == "sbatch" ]]; then
        ${SUBMIT} ${SCRIPT_DIR}/replace_ICE.sh ${dtg}
    elif [[ ${BATCH_SYSTEM} == "qsub" ]]; then
        echo -e "${SUBMIT}\n${SCRIPT_DIR}/replace_ICE.sh ${dtg}" > submit_ICE_REPLACE.sh
        qsub submit_ICE_REPLACE.sh
        rm submit_ICE_REPLACE.sh
    fi
    unset NNENS
    [[ ${?} > 0 ]] && echo "FATAL with SUBMIT_ICE_REPLACE" && exit 1
done
