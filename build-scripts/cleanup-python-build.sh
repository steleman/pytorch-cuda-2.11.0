#!/bin/bash

here="`pwd`"

echo "rm -rf ${here}/build"
rm -rf ${here}/build

echo "find . -type d -name '__pycache__' -exec rm -rf {} \; -print > /dev/null 2>&1"
find . -type d -name '__pycache__' -exec rm -rf {} \; -print > /dev/null 2>&1

echo "rm -rf build-libtorch-macos libtorch_python_2.7.1_700.macos_24.5.0.arm64.egg-info dist-libtorch-macos build-pytorch-macos torch_python_2.7.1_700.macos_24.5.0.arm64.egg-info dist-pytorch-macos"
rm -rf build-libtorch-macos libtorch_python_2.7.1_700.macos_24.5.0.arm64.egg-info dist-libtorch-macos build-pytorch-macos torch_python_2.7.1_700.macos_24.5.0.arm64.egg-info dist-pytorch-macos
find . -type f -name "*.whl" -exec rm -f {} \; -print

for file in \
  ./torch/fbgemm_gpu/fbgemm_gpu_py.so \
  ./torch/lib/libaoti_custom_ops.so \
  ./torch/lib/libbackend_with_compiler.so \
  ./torch/lib/libc10_cuda.so \
  ./torch/lib/libc10d_cuda_test.so \
  ./torch/lib/libc10.so \
  ./torch/lib/libc10.so.${pytorch_short_version} \
  ./torch/lib/libc10.so.${pytorch_version} \
  ./torch/lib/libcaffe2_nvrtc.so \
  ./torch/lib/libgloo_cuda.so \
  ./torch/lib/libgloo.so \
  ./torch/lib/libjitbackend_test.so \
  ./torch/lib/libkineto.so \
  ./torch/lib/libnnapi_backend.so \
  ./torch/lib/libshm.so \
  ./torch/lib/libshm.so.${pytorch_short_version} \
  ./torch/lib/libshm.so.${pytorch_version} \
  ./torch/lib/libtensorpipe_cuda.so \
  ./torch/lib/libtensorpipe.so \
  ./torch/lib/libtorchbind_test.so \
  ./torch/lib/libtorch_cpu.so \
  ./torch/lib/libtorch_cpu.so.${pytorch_short_version} \
  ./torch/lib/libtorch_cpu.so.${pytorch_version} \
  ./torch/lib/libtorch_cuda_linalg.so \
  ./torch/lib/libtorch_cuda.so \
  ./torch/lib/libtorch_global_deps.so \
  ./torch/lib/libtorch_global_deps.so.${pytorch_short_version} \
  ./torch/lib/libtorch_global_deps.so.${pytorch_version} \
  ./torch/lib/libtorch_nvshmem.so \
  ./torch/lib/libtorch_python.so \
  ./torch/lib/libtorch_python.so.${pytorch_short_version} \
  ./torch/lib/libtorch_python.so.${pytorch_version} \
  ./torch/lib/libtorch.so \
  ./torch/lib/libtorch.so.${pytorch_short_version} \
  ./torch/lib/libtorch.so.${pytorch_version} \
  ./torch/lib/libuv.so \
  ./torch/lib/libuv.so.1 \
  ./torch/lib/libuv.so.1.0.0 \
  ./torch/lib/libasmjit.a \
  ./torch/lib/libbenchmark.a \
  ./torch/lib/libbenchmark_main.a \
  ./torch/lib/libclog.a \
  ./torch/lib/libdnnl.a \
  ./torch/lib/libfbgemm.a \
  ./torch/lib/libfmt.a \
  ./torch/lib/libfp16.a \
  ./torch/lib/libfxdiv.a \
  ./torch/lib/libgmock.a \
  ./torch/lib/libgmock_main.a \
  ./torch/lib/libgtest.a \
  ./torch/lib/libgtest_main.a \
  ./torch/lib/libittnotify.a \
  ./torch/lib/libjitprofiling.a \
  ./torch/lib/libmicrokernels-all.a \
  ./torch/lib/libmicrokernels-prod.a \
  ./torch/lib/libnnpack.a \
  ./torch/lib/libnnpack_reference_layers.a \
  ./torch/lib/libpsimd.a \
  ./torch/lib/libpytorch_qnnpack.a \
  ./torch/lib/libtensorpipe_uv.a \
  ./torch/lib/libuv.a \
  ./torch/lib/libXNNPACK.a
do
  rm -f ${file}
done

find . -name "*.a" -exec rm -f {} \; -print
find . -name "*.so" -exec rm -f {} \; -print
find . -name "*.o" -exec rm -f {} \; -print
find . -name "*.dylib" -exec rm -f {} \; -print
find . -name "*.metallib" -exec rm -f {} \; -print
find . -type f -name "*.o" -exec rm -f {} \; -print
find . -type f -name "*.pyc" -exec rm -f {} \; -print
find . -type d -name '__pycache__' -exec rm -rf {} \; -print

cd ${here}/torch/lib
rm -f *.dylib

cd ${here}/torch
rm -rf bin
mkdir bin

rm -rf test
mkdir test

cd ${here}

rm -rf ./build
rm -rf ./torch.egg-info

