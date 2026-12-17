#!/bin/bash

set -eu

PATCHES=(patches/*)
ROOT=$(pwd)

for dep_path in "${PATCHES[@]}"; do
  if [ -d "$dep_path" ]; then
    patches=($dep_path/*)
    dep=${dep_path#*/}
    pushd ./libmpv/$dep
    echo "Patching $dep..."
    for patch in "${patches[@]}"; do
      if git apply --reverse --check "$ROOT/$patch" 2>/dev/null; then
        echo "Skipping already applied $patch..."
      else
        echo "Applying $patch..."
        git apply "$ROOT/$patch"
      fi
    done
    popd
  fi
done
