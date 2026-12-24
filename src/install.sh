#!/bin/bash
wget https://github.com/ggml-org/llama.cpp/releases/download/$1/llama-$1-bin-android-arm64-snapdragon.tar.gz -P llama-tar-gz
tar -xzf llama-tar-gz/llama-$1-bin-android-arm64-snapdragon.tar.gz -C llama
chmod +x llama/llama-$1/bin/*

./change.sh $1