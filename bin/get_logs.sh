#!/usr/bin/env bash

if [ "${1}" == "--pause" ]; then
    PAUSE=1
    PARAMS="${@:2}"
else
    PAUSE=0
    PARAMS="$@"
fi

LOG_LABELS="app=app
            app=data-input
            app=dgp-server
            app=dgp-ui
            app=emails
            app=auth
            app=data-api
            app=db-backup
            app=elasticsearch
            app=kibana
            app=list-manager
            app=mcp
            app=nginx
            app=pipelines
            app=postgres
            app=search-api"

for label in $LOG_LABELS; do
    echo "${label}"
    kubectl -n budgetkey logs -l "${label}" $PARAMS
    [ "${PAUSE}" == "1" ] && read -p "Press <Return> to continue..."
done
