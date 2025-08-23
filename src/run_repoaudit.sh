#!/bin/bash
SCAN_TYPE=$1
LANGUAGE=Cpp
MODEL=deepseek-v3
BUG_TYPE=NPD
PROJECT=sofa-pbrpc

# For demo/test run
python3 repoaudit.py \
    --language $LANGUAGE \
    --model-name $MODEL \
    --project-path ../benchmark/${LANGUAGE}/${PROJECT} \
    --bug-type $BUG_TYPE \
    --is-reachable \
    --temperature 0.0 \
    --scan-type dfbscan \
    --call-depth 3 \
    --max-neural-workers 30
