#!/usr/bin/env bash
cmake -Boutput -GNinja -DCMAKE_TOOLCHAIN_FILE=./cortex_m7.cmake -DCMAKE_BUILD_TYPE=Release
