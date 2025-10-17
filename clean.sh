#!/bin/bash

# Require sudo
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root: sudo $0"
  exit 1
fi

echo "Cleaning gradle cache..."
rm -rf ~/.gradle/caches/*

echo "Cleaning npm cache..."
npm cache clean --force

echo "Cleaning bun cache..."
rm -rf ~/.bun/install/cache

echo "Cleaning yarn cache..."
yarn cache clean

echo "Cleaning Android cache..."
rm -rf ~/.android/cache
rm -rf ~/.android/build-cache

echo "Cleaning Xcode cache..."
rm -rf ~/Library/Developer/Xcode/DerivedData
