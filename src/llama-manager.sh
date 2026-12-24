#!/bin/bash
chmod +x setup.sh
chmod +x install.sh
chmod +x change.sh
chmod +x list.sh

if [[ $1 == --setup || $1 == -s ]]; then
  ./setup.sh
elif [[ $1 == --install || $1 == -i ]]; then
  ./install.sh $2
elif [[ $1 == --change || $1 == -c ]]; then
  ./change.sh $2
elif [[ $1 == --list || $1 == -l ]]; then
  ./list.sh
else

echo "		--setup or -s"
echo "setup llama-manager"

echo "		--install or -i (\$1 = llama-cpp version(bXXXXX))"
echo "install llama version"

echo "		--change or -c (\$1 = llama-cpp version(bXXXXX)"
echo "change llama.cpp version"

echo "		--list or -l"
echo "list of llama.cpp versions"
fi