#!/usr/bin/env bash

mode=$1

rm -rf _site
cp config.json _data
curl https://raw.githubusercontent.com/pheyvaer/robots-txt/refs/heads/main/robots.txt -o _includes/_robots.txt --fail
MODE=$mode node ./node_modules/@11ty/eleventy/cmd.js
