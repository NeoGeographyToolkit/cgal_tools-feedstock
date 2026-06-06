#!/usr/bin/env bash
set -ex

# cgal_tools (mesh utilities: fill_holes, smoothe_mesh, rm_connected_components,
# simplify_mesh). CGAL comes from conda (version 6.x). cgal_tools uses
# find_package(CGAL) from the system (no FetchContent). Source of truth for the
# flags: stereopipeline-feedstock/recipe/build.sh.
mkdir -p build && cd build
cmake ${CMAKE_ARGS}                              \
    -DCMAKE_BUILD_TYPE=Release                   \
    -DCMAKE_PREFIX_PATH=${PREFIX}                \
    -DCGAL_TOOLS_INSTALL_DIR=${PREFIX}           \
    -DCMAKE_VERBOSE_MAKEFILE=ON                  \
    ..
make -j${CPU_COUNT} install
