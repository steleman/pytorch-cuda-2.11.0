#----------------------------------------------------------------
# Generated CMake target import file for configuration "Release".
#----------------------------------------------------------------

# Commands may need to know the format version.
set(CMAKE_IMPORT_FILE_VERSION 1)

# Import target "gloo" for configuration "Release"
set_property(TARGET gloo APPEND PROPERTY IMPORTED_CONFIGURATIONS RELEASE)
set_target_properties(gloo PROPERTIES
  IMPORTED_LOCATION_RELEASE "/src/steleman/programming/libtorch/20260327/pytorch-2.11.0-python/torch/lib/libgloo.so"
  IMPORTED_SONAME_RELEASE "libgloo.so"
  )

list(APPEND _cmake_import_check_targets gloo )
list(APPEND _cmake_import_check_files_for_gloo "/src/steleman/programming/libtorch/20260327/pytorch-2.11.0-python/torch/lib/libgloo.so" )

# Import target "gloo_cuda" for configuration "Release"
set_property(TARGET gloo_cuda APPEND PROPERTY IMPORTED_CONFIGURATIONS RELEASE)
set_target_properties(gloo_cuda PROPERTIES
  IMPORTED_LOCATION_RELEASE "/src/steleman/programming/libtorch/20260327/pytorch-2.11.0-python/torch/lib/libgloo_cuda.so"
  IMPORTED_SONAME_RELEASE "libgloo_cuda.so"
  )

list(APPEND _cmake_import_check_targets gloo_cuda )
list(APPEND _cmake_import_check_files_for_gloo_cuda "/src/steleman/programming/libtorch/20260327/pytorch-2.11.0-python/torch/lib/libgloo_cuda.so" )

# Commands beyond this point should not need to know the version.
set(CMAKE_IMPORT_FILE_VERSION)
