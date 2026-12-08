#!/bin/sh

set -ux
dtg=${1:-$dtg}
source ${SCRIPT_DIR}/defaults.sh
file_land_states="${dir_land_states}/ufs_land_restart.${dtg:0:4}-${dtg:4:2}-${dtg:6:2}_00-00-00.nc"
dir_in=${IC_DIR}/sfs.${dtg:0:8}/00/mem${NNENS}/model/atmos/input

PYTHON=$(which python)
${PYTHON} ${SCRIPT_DIR}/LAND_UPDATE/spinup/replace_land_states.py ${dir_in}/ ${file_land_states} 
[[ $? > 0 ]] && echo "FATAL in replay_land_states.py" && exit 1

echo 'SUCCESSFUL: replace_LAND.sh'
exit 0
