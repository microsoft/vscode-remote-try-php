#!/bin/sh
set -eu

if [ "$(command -v git)" != "/usr/local/bin/git" ]; then
	echo "Expected the source-built Git installation at /usr/local/bin/git." >&2
	exit 1
fi

if dpkg-query -W -f='${db:Status-Abbrev}\n' git 2>/dev/null | grep -q '^ii'; then
	apt-get purge -y git
	apt-get clean
	rm -rf /var/lib/apt/lists/*
fi

if [ -e /usr/bin/git ]; then
	echo "The system Git binary was not removed." >&2
	exit 1
fi
