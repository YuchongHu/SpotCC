#!/bin/bash

NODE_NUM=3
IP_LIST=(
    172.24.1.3
    172.24.1.191
    172.24.1.195
)
USER=root
HOME=/root/SpotCC
BUILD_PATH=$HOME/build
BIN_PATH=$BUILD_PATH/install/bin

CONF_PATH=$HOME/conf
CONF_FILE=SpotCC_test.json


BACK_BIN=backend_server
FRONT_BIN=image_frontend
CLIENT_BIN=image_client

DATASET=cifar10
INPUT_PATH=/$USER/input/$DATASET/data

# run backend
for((i=0;i<$NODE_NUM;i++));
do
{
    IP=${IP_LIST[i]}
    ssh $USER@$IP "cd $BUILD_PATH; source /etc/profile; ./install/bin/$FRONT_BIN ../conf/$CONF_FILE"
} &
done