#!/bin/bash
set -e

# Verify the path is set.
if [ -z "${RYU_PATH}" ]; then
    echo "RYU_PATH appears to not be set! Check your exlaunch.sh?"
fi

# Setup the path to the game's mods folder.
export MODS_PATH=${RYU_PATH}/mods/contents/${PROGRAM_ID}/DMLSwitchPort

# Ensure directory exists.
mkdir -p ${MODS_PATH}/exefs;

# Remove any existing files in the target exefs directory so deploy is clean.
if [ -d "${MODS_PATH}/exefs" ]; then
    # remove everything inside exefs but keep the directory itself
    find "${MODS_PATH}/exefs" -mindepth 1 -maxdepth 1 -exec rm -rf {} + || true
fi

# Copy over files (preserve attributes). Use '.' to include hidden files.
cp -a "${OUT}/." "${MODS_PATH}/exefs/"