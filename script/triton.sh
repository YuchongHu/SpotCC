#!/bin/bash

NODE_NUM=1
IP_LIST=(
    172.24.1.3
)
USER=root
TRITON_PATH=/$USER/server/docs/examples

for((i=0;i<$NODE_NUM;i++));
do
{
    IP=${IP_LIST[i]}
    ssh $USER@$IP "cd $TRITON_PATH; docker run --gpus=1 --rm --net=host -v ${PWD}/model_repository:/models nvcr.io/nvidia/tritonserver:24.06-py3 tritonserver --model-repository=/models"
} &
done