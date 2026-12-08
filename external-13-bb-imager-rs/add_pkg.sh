#!/bin/bash

base="/var/www/html/repos/"
outgoing="/var/www/html/farm/outgoing"

source ../version.sh

deb_arch="arm64"

if [ ! -f ./bb-imager-cli_${bb_imager_rs_version}_${deb_arch}.deb ] ; then
	rm -rf ./bb-imager-cli_*.deb || true
	wget -c https://github.com/beagleboard/bb-imager-rs/releases/download/${bb_imager_rs_version}/bb-imager-cli_${bb_imager_rs_version}_${deb_arch}.deb
fi

if [ ! -f ./bb-imager-gui_${bb_imager_rs_version}_${deb_arch}.deb ] ; then
	rm -rf ./bb-imager-gui_*.deb || true
	wget -c https://github.com/beagleboard/bb-imager-rs/releases/download/${bb_imager_rs_version}/bb-imager-gui_${bb_imager_rs_version}_${deb_arch}.deb
fi

run () {
	reprepro --section misc -b ${repo} -C main includedeb ${suite} ./bb-imager-cli_${bb_imager_rs_version}_${deb_arch}.deb
	reprepro --section misc -b ${repo} -C main includedeb ${suite} ./bb-imager-gui_${bb_imager_rs_version}_${deb_arch}.deb
}

runner () {
	repo="${base}${dist}/"
	echo ${suite}
	run
}

start_run () {
	deb_arch="arm64"

	dist="debian-trixie-arm64"
	suite="trixie" ; runner
}

if [ ! -f /tmp/cron.lock ] ; then
	start_run
else
	echo "reprepro running"
fi
#
