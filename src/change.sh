#!/bin/bash
rm run.sh
rm server.sh

echo "LD_LIBRARY_PATH=\"$PWD/llama/llama-$1/lib:$PWD/lib64\" ADSP_LIBRARY_PATH=\"$PWD/llama/llama-$1/lib\" ./llama/llama-$1/bin/llama-cli -m \$1 --device HTP0 -ngl 99" | tee run.sh
echo "LD_LIBRARY_PATH=\"$PWD/llama/llama-$1/lib:$PWD/lib64\" ADSP_LIBRARY_PATH=\"$PWD/llama/llama-$1/lib\" ./llama/llama-$1/bin/llama-server -m \$1 --device HTP0 -ngl 99 --host 0.0.0.0" | tee server.sh

chmod +x run.sh
chmod +x server.sh