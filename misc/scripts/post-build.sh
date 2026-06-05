#!/bin/bash
set -e

OUT_NSO=${OUT}/${BINARY_NAME}
OUT_NPDM=${OUT}/main.npdm

# Clear older build.
rm -rf ${OUT}

# Create out directory.
mkdir ${OUT}

# Copy build into out
mv ${NAME}.nso ${OUT_NSO}
mv ${NAME}.npdm ${OUT_NPDM}

# If RYU_PATH is set, copy the shared/ folder contents there so builds include shared resources
if [ ! -z "${RYU_PATH}" ]; then
    mkdir -p "${RYU_PATH}"
    cp -a "${PWD}/shared/." "${RYU_PATH}/"
fi
# Copy ELF to user path if defined.
if [ ! -z $ELF_EXTRACT ]; then
    cp "$NAME.elf" "$ELF_EXTRACT"
fi
