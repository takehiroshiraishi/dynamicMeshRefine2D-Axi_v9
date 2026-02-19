# dynamicMeshRefine2D-Axi
2D and Axisymmetric Dynamic Mesh Refinement Libraries.  
Allows dynamic meshing in 2D planar and axisymmetric geometries.  
Based on the OpenFOAM 3D dynamic meshing.

*Author:*        Takehiro Shiraishi (Original code: Ahmad Baniabedalruhman)  
*Version:*       Adapted for OpenFOAM v9 and tailored for OpenFOAM v2412

## Installation/Compiling
   Copy the entire directory to:  $WM_PROJECT_USER_DIR/src/.  

### Select OpenFOAM target (v9 or v2412)
   This repository keeps both build profiles. Select one before compiling:
   ```
   $ cd $WM_PROJECT_USER_DIR/src/dynamicMeshRefine2D-Axi_v9
   $ ./tools/select-openfoam-target.sh v9
   ```
   or
   ```
   $ ./tools/select-openfoam-target.sh v2412
   ```

### Compile
   ```
   $ cd $WM_PROJECT_USER_DIR/src/dynamicMeshRefine2D-Axi_v9/dynamicMesh
   $ wclean
   $ wmake libso
   $ cd $WM_PROJECT_USER_DIR/src/dynamicMeshRefine2D-Axi_v9/dynamicFvMesh
   $ wclean
   $ wmake libso
   ```

## Running the Tutorial:   2d-dropInShearFlowCa0.3

1) Changes to <caseDir>/constant/dynamicMeshDict:
   a) 2D planar geometry:  
   
      dynamicRefineFvMesh       ---> dynamicRefineFvMesh2D   
      dynamicRefineFvMeshCoeffs ---> dynamicRefineFvMesh2DCoeffs  
      Parameter values:
      
        "axis" = 0: x-axis is normal to "empty" faces and min(x)<"axisVal"<max(x)
        "axis" = 1: y-axis is normal to "empty" faces and min(y)<"axisVal"<max(y)
        "axis" = 2: z-axis is normal to "empty" faces and min(z)<"axisVal"<max(z)

   b) Axisymmetric geometry:
   
      dynamicRefineFvMesh       ---> dynamicRefineFvMeshAxi  
      dynamicRefineFvMeshCoeffs ---> dynamicRefineFvMeshAxiCoeffs  
      Parameter values: 
   
        "axis" = 0: x-axis is normal to "wedge" faces and "axisVal" = centerLine x-value
        "axis" = 1: y-axis is normal to "wedge" faces and "axisVal" = centerLine y-value
        "axis" = 2: z-axis is normal to "wedge" faces and "axisVal" = centerLine z-value


2) Run the case:
   a) run "blockMesh"
   b) run "setFields"
   c) run "interFoam"

