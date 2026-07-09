#!/usr/bin/env bash
set -e

if [ ! -s .creds ]
then
  echo "fill .creds with your bitbucket access token"
  exit 1
fi

tag="t0"
echo $tag > .tag

make build

docker save -o custom-nmos-cpp.tar nmos-cpp:${tag}
#scp custom-nmos-cpp-${tag}.tar nmos:~/easy-nmos/
