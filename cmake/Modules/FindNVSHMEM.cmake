# Script to find NVIDIA NVSHMEM
# Defines the following:
#   NVSHMEM_FOUND       - if the package is found
#   NVSHMEM_INCLUDE_DIR - the directory for 'nvtx3'
#   NVSHMEM_HOST_LIB    - the host library linked for using NVSHMEM
#   NVSHMEM_DEVICE_LIB  - the device library linked for using NVSHMEM
#

include(FindPackageHandleStandardArgs)
unset(NVSHMEM_FOUND)

message(STATUS "Searching for NVSHMEM CUDA version ${NVSHMEM_CUDA_VERSION}")

find_path(NVSHMEM_INCLUDE_DIR
          NAMES nvshmem.h
          HINTS /usr/include/nvshmem_${NVSHMEM_CUDA_VERSION}
          PATHS /usr/include/nvshmem_${NVSHMEM_CUDA_VERSION})

find_library(NVSHMEM_HOST_LIB
             NAMES nvshmem_host libnvshmem_host.so.3
             HINTS /usr/lib64/nvshmem/${NVSHMEM_CUDA_VERSION}
             PATHS /usr/lib64/nvshmem/${NVSHMEM_CUDA_VERSION})

find_library(NVSHMEM_DEVICE_LIB
             NAMES nvshmem_device
             HINTS /usr/lib64/nvshmem/${NVSHMEM_CUDA_VERSION}
             PATHS /usr/lib64/nvshmem/${NVSHMEM_CUDA_VERSION})

# set NVSHMEM_FOUND
find_package_handle_standard_args(NVSHMEM DEFAULT_MSG NVSHMEM_INCLUDE_DIR NVSHMEM_HOST_LIB NVSHMEM_DEVICE_LIB)

# set external variables for usage in CMakeLists.txt
if (NVSHMEM_FOUND)
  set(NVSHMEM_FOUND true)
  message(STATUS "NVSHMEM Found.")
  message(STATUS "NVSHMEM_INCLUDE_DIR: ${NVSHMEM_INCLUDE_DIR}")
  message(STATUS "NVSHMEM_HOST_LIB: ${NVSHMEM_HOST_LIB}")
  message(STATUS "NVSHMEM_DEVICE_LIB: ${NVSHMEM_DEVICE_LIB}")
  mark_as_advanced(NVSHMEM_FOUND)
  mark_as_advanced(NVSHMEM_INCLUDE_DIR)
  mark_as_advanced(NVSHMEM_HOST_LIB)
  mark_as_advanced(NVSHMEM_DEVICE_LIB)
else()
  message(STATUS "NVSHMEM not found.")
endif()

