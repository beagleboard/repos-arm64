#!/bin/bash

version="main/m/mesa/mesa_26.3.3-1"

if [ -d ./dl/ ] ; then
	rm -rf ./dl/ || true
fi
mkdir ./dl/ || true
cd ./dl/
dget -u http://deb.debian.org/debian/pool/${version}.dsc || dget -u https://incoming.debian.org/debian-buildd/pool/${version}.dsc
cd ../
