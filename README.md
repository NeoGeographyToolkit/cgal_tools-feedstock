About cgal_tools-feedstock
==========================

Feedstock license: [BSD-3-Clause](LICENSE.txt)

Home: https://github.com/NeoGeographyToolkit/cgal_tools

Package license: Apache-2.0

Summary: CGAL-based mesh utilities (fill_holes, smoothe_mesh,
rm_connected_components, simplify_mesh) used by the Ames Stereo Pipeline (ASP).

This is one of the feedstocks for the MultiView component breakup, so that ASP
dependencies build as separate conda packages instead of inline in the
stereopipeline-feedstock build. Built for linux-aarch64 (and other platforms)
and published to the nasa-ames-stereo-pipeline channel.

Building
--------

Built inside a linux/arm64 container with conda-build:

    conda build recipe -c conda-forge -c nasa-ames-stereo-pipeline \
      --output-folder /path/to/local/channel
