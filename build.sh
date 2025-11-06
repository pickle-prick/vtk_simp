#!/bin/bash

set -e

VTK_INCLUDE_DIR="/usr/include/vtk"
VTK_LIB_DIR="/usr/lib"

VTK_MODULES=(
  -lvtkCommonColor
  -lvtkCommonCore
  -lvtkCommonDataModel
  -lvtkCommonExecutionModel
  -lvtkFiltersSources
  -lvtkInteractionStyle
  -lvtkRenderingContextOpenGL2
  -lvtkRenderingCore
  -lvtkRenderingFreeType
  -lvtkRenderingGL2PSOpenGL2
  -lvtkRenderingOpenGL2
  -lvtksys
)

CXXFLAGS="-I$VTK_INCLUDE_DIR"
LDFLAGS="-L$VTK_LIB_DIR ${VTK_MODULES[*]}"

g++ $CXXFLAGS -o ./build/main ./src/main.cpp $LDFLAGS 
