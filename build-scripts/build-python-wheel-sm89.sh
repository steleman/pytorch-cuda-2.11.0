#!/bin/bash

if [ -e /etc/profile.d/modules.sh ] ; then
  source /etc/profile.d/modules.sh
fi

module load mpi/openmpi-x86_64

cuda_archs_enabled="89"
cuda_arch_list="8.9"
here="`pwd`"
arch="`uname -m`"
outfile="${here}/pytorch-wheel-python3-whl-configure-sm-${cuda_archs_enabled}.log"
build_outfile="${here}/pytorch-wheel-python3-whl-build-sm-${cuda_archs_enabled}.log"
export CUDA_VERSION="12.9"
export CUDA_HOME="/usr/local/cuda-${CUDA_VERSION}"
cuda_target_lib="${CUDA_HOME}/targets/${arch}-linux/lib"
libnvrtc_filepath="${cuda_target_lib}/libnvrtc.so"
system_incdir="/usr/include"
system_libdir="/usr/lib64"
prefix="/usr/lib64/python3.13/site-packages/torch"
pytorch_version="2.11.0"
pytorch_short_version="2.11"
pytorch_string_version="2_11_0"
pytorch_prefix="/opt/pytorch/${pytorch_version}"
pytorch_incdir="${pytorch_prefix}/include"
pytorch_libdir="${pytorch_prefix}/lib64"
use_system_onnx=1
fcversion="fc41"
buildversion="700"

linker_type="BFD"
bfd_linker_flags="-Wl,--no-relax -Wl,-z -Wl,noreloc-overflow"
bfd_linker_flags="${bfd_linker_flags} -Wl,--export-dynamic"
bfd_linker_flags="${bfd_linker_flags} -Wl,-rpath,${prefix}/lib"
bfd_linker_flags="${bfd_linker_flags} -Wl,-rpath,${CUDA_HOME}/lib64"
bfd_linker_flags="${bfd_linker_flags} -Wl,-rpath,${cuda_target_lib}"
exe_linker_flags="-Wl,--no-relax"
exe_linker_flags="${exe_linker_flags} -Wl,-rpath,${prefix}/lib"
exe_linker_flags="${exe_linker_flags} -Wl,-rpath,${CUDA_HOME}/lib64"
exe_linker_flags="${exe_linker_flags} -Wl,-rpath,${cuda_target_lib}"

cmake_build_rpath="${pytorch_libdir};${cuda_libdir};${cuda_targets_libdir};${openmpi_libdir}"
cmake_install_rpath="${pytorch_libdir};${cuda_libdir};${cuda_targets_libdir};${openmpi_libdir}"

openmpi_libdir="/usr/lib64/openmpi/lib"
export PATH="${CUDA_HOME}/bin:/usr/lib64/openmpi/bin:/usr/local/bin:/usr/sbin:/usr/bin:${PATH}"
export MAKE="/usr/bin/gmake"
export GMAKE="/usr/bin/gmake"
export MAX_JOBS=1
export MAXJOBS=1

export CC="/usr/bin/gcc"
export CXX="/usr/bin/g++"
export CFLAGS="-Wall -Wextra"
export CXXFLAGS="-Wall -Wextra"
export CPPFLAGS="-D_GNU_SOURCE -D_XOPEN_SOURCE=700"
export CMAKE="/usr/bin/cmake"
export CMAKE_BUILD_TYPE="Release"
export CMAKE_MAKE_PROGRAM=${GMAKE}
export CMAKE_C_COMPILER="${CC}"
export CMAKE_CXX_COMPILER="${CXX}"
export CMAKE_CUDA_COMPILER="${CUDA_HOME}/bin/nvcc"
export CUDACXX="${CUDA_HOME}/bin/nvcc"
export CMAKE_C_FLAGS="${CPPFLAGS} ${CFLAGS}"
export CMAKE_CXX_FLAGS="${CPPFLAGS} ${CXXFLAGS}"
export CMAKE_C_FLAGS_RELEASE="${CPPFLAGS} ${CFLAGS}"
export CMAKE_CXX_FLAGS_RELEASE="${CPPFLAGS} ${CXXFLAGS}"
export CMAKE_C_STANDARD="11"
export CMAKE_CXX_STANDARD="17"
export CMAKE_C_EXTENSIONS=1
export CMAKE_CXX_EXTENSIONS=1
export CMAKE_LINKER_TYPE="${linker_type}"
export CMAKE_EXE_LINKER_FLAGS="${bfd_linker_flags}"
export CMAKE_SHARED_LINKER_FLAGS="${bfd_linker_flags}"
export CMAKE_MODULE_LINKER_FLAGS="${bfd_linker_flags}"
export CMAKE_POSITION_INDEPENDENT_CODE=1
export CMAKE_VERBOSE_MAKEFILE=1
export CMAKE_SUPPRESS_REGENERATION=1
export CMAKE_BUILD_RPATH="${cmake_build_rpath}"
export CMAKE_INSTALL_RPATH="${cmake_install_rpath}"
export USE_COLORIZE_OUTPUT=0
export BUILD_BINARY=1
export BUILD_CUSTOM_PROTOBUF=0
export BUILD_PYTHON=1
export BUILD_SHARED_LIBS=1
export BUILD_TEST=1
export BUILD_AOT_INDUCTOR_TEST=0
export BUILD_STATIC_RUNTIME_BENCHMARK=0
export USE_CUDA=1
export CUDA_MAJOR="12"
export CUDA_MINOR="9"
export CUDA_VERSION="${CUDA_MAJOR}.${CUDA_MINOR}"
export CUDA_TARGET_INCDIR="${CUDA_HOME}/targets/${arch}-linux/include"
export CUDA_TARGET_LIBDIR="${CUDA_HOME}/targets/${arch}-linux/lib"
export CUDA_TOOLKIT_TARGET_INCLUDE="${CUDA_TARGET_INCDIR}"
export CUDA_ARCH_LIST="${cuda_arch_list}"
export TORCH_CUDA_ARCH_LIST="${cuda_arch_list}"
export CUDA_nvrtc_LIBRARY="${libnvrtc_filepath}"
export CUDA_NVRTC_LIB="${libnvrtc_filepath}"
export CMAKE_CUDA_ARCHITECTURES="${cuda_archs_enabled}"
export BLAS="OpenBLAS"
export BUILD_LAZY_CUDA_LINALG=1
export USE_ROCM=0
export USE_CUDNN=1
export USE_CUSPARSELT=1
export USE_CUDSS=1
export USE_CUFILE=1
export USE_CUPTI_SO=1
export USE_NCCL=1
export USE_TENSORRT=1
export CUSPARSELT_LIBRARY_PATH="/usr/lib64/libcusparseLt.so"
export CUSPARSELT_INCLUDE_PATH="/usr/include"
export CUDA_CUDART_LIBRARY_PATH="${cuda_target_lib}/libcudart.so"
export NCCL_ROOT_DIR="/usr"
export TENSORRT_LIBRARY="/usr/lib64/libnvinfer.so"
export TENSORRT_INCLUDE_DIR="/usr/include"
export USE_TCP_OPENSSL_LINK=1
export USE_TCP_OPENSSL_LINK_DEFAULT=1
export USE_TCP_OPENSSL_LOAD=0
export USE_TCP_OPENSSL_LOAD_DEFAULT=0
export GLOO_USE_CUDA_TOOLKIT=1
export GLOO_USE_TORCH_DTYPES=1
export GLOO_USE_NCCL=1
export GLOO_USE_AVX=1
export USE_GLOO_IBVERBS=1
export GLOO_INSTALL=1
export BUILD_BENCHMARK=0
export USE_C10D_GLOO=1
export USE_C10D_NCCL=1
export USE_C10D_MPI=1
export NVSHMEM_CUDA_VERSION="${CUDA_MAJOR}"
export CUTLASS_NVCC_EMBED_CUBIN=1
export CUTLASS_NVCC_EMBED_PTX=1
export CUTLASS_NVCC_VERBOSE=1
export CUTLASS_ENABLE_F16C=1
export CUTLASS_NVCC_ARCHS_ENABLED="${cuda_archs_enabled}"
export CUTLASS_LIBRARY_KERNELS="all"
export CUTLASS_LIBRARY_INSTANTIATION_LEVEL="max"
export CUTLASS_ENABLE_TENSOR_CORE_MMA_DEFAULT=1
export CUTLASS_ENABLE_TENSOR_CORE_MMA=1
export CUTLASS_ENABLE_CUBLAS=1
export CUTLASS_ENABLE_CUDNN=1
export CUTLASS_ENABLE_GDC_FOR_SM90=1
export CUTLASS_ENABLE_GDC_FOR_SM100=1
export CUTLASS_ENABLE_GDC_FOR_SM100_DEFAULT=1
export CUTLASS_ENABLE_SM90_EXTENDED_MMA_SHAPES=1
export SLEEF_SHOW_CONFIG=1
export SLEEF_ENABLE_LTO=1
export SLEEF_BUILD_SCALAR_LIB=1
export SLEEF_ENABLE_CUDA=1
export SLEEF_ENABLE_CXX=1
export BUILD_ONNX_PYTHON=1
export USE_LITE_PROTO=0
export USE_NCCL=1
export USE_SYSTEM_NCCL=1
export USE_XPU=0
export USE_NUMA=1
export USE_NVRTC=1
export USE_OPENCL=1
export USE_OPENMP=1
export USE_SYSTEM_EIGEN_INSTALL=1
export USE_ITT=1
export USE_DISTRIBUTED=1
export USE_UCC=0
export USE_GLOO=1
export USE_GLOO_WITH_OPENSSL=1
export USE_C10D_GLOO=1
export USE_C10D_NCCL=1
export USE_MPI=1
export USE_C10D_MPI=1
export USE_C10D_GLOO=1
export USE_C10D_NCCL=1
export USE_NUMPY=1
export USE_TENSORPIPE=1
export USE_KINETO=1
export HAVE_SOVERSION=1
export USE_CCACHE=0
export BUILD_FUNCTORCH=1
export USE_SYSTEM_LIBS=1
export USE_SYSTEM_SLEEF=1
export USE_SYSTEM_ONNX=1
export ONNX_CMAKE_CONFIG="${system_libdir}/cmake/ONNX/"
export USE_SYSTEM_EIGEN_INSTALL=1
export USE_SYSTEM_FP16=1
export USE_SYSTEM_PSIMD=1
export USE_SYSTEM_FXDIV=1
export USE_SYSTEM_PTHREADPOOL=1
export USE_SYSTEM_CPUINFO=1
export USE_SYSTEM_PYBIND11=1
export USE_SYSTEM_NVTX=1
export USE_GOLD_LINKER=0
export USE_MKLDNN=1
export MKLDNN_CPU_RUNTIME="OMP"
export MKL_THREADING="OMP"
export ATEN_AVX512_256="TRUE"
export PYTORCH_BUILD_VERSION="${pytorch_version}"
export PYTORCH_BUILD_NUMBER="700"
export MKL_THREADING="OMP"
export CUDAHOSTCXX="${CXX}"
export CUDA_NVCC_EXECUTABLE="${CUDA_HOME}/bin/nvcc"
export CUDACXX="${CUDA_HOME}/bin/nvcc"
export FLASH_ATTENTION_ENABLE_AUTOGRAD_CHECK=1
export Torch_DIR="${here}/torch/share/cmake/Torch"
export PRINT_CMAKE_DEBUG_INFO=1

export CUDNN_LIB_DIR="${system_libdir}"
export CUDNN_INCLUDE_DIR="${system_incdir}"
export CUDNN_LIBRARY="${system_libdir}"

export NCCL_ROOT="/usr"
export NCCL_LIB_DIR="${system_libdir}"
export NCCL_INCLUDE_DIR="${system_incdir}"

export ATEN_THREADING="OMP"
export USE_SYSTEM_LIBS=1

export USE_MIMALLOC=1
export USE_PRIORITIZED_TEXT_FOR_LD=0

export TORCH_PACKAGE_NAME="torch-python-${pytorch_version}-${buildversion}.${fcversion}.${arch}"
export LIBTORCH_PACKAGE_NAME="libtorch-python-${pytorch_version}-${buildversion}.${fcversion}.${arch}"
export TORCH_PACKAGE_VERSION="${pytorch_version}.${buildversion}"

echo "rm -rf ./build ./dist"
rm -rf ./build ./dist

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

echo "find . -type d -name '__pycache__' -exec rm -rf {};"
find . -type d -name '__pycache__' -exec rm -rf {} \; -print > /dev/null 2>&1

echo "find . -type f -name "*.so" -exec rm -f {};"
find . -type f -name "*.so" -exec rm -f {} \; -print > /dev/null 2>&1

echo "find . -type f -name "*.o" -exec rm -f {};"
find . -type f -name "*.o" -exec rm -f {} \; -print > /dev/null 2>&1

echo "find . -type f -name "*.a" -exec rm -f {};"
find . -type f -name "*.a" -exec rm -f {} \; -print > /dev/null 2>&1

echo "cat /dev/null > ${outfile}"
cat /dev/null > ${outfile}

echo "cat /dev/null > ${build_outfile}"
cat /dev/null > ${build_outfile}

echo "=============================================" >> ${outfile}
echo "CMAKE_CUDA_COMPILER: ${CMAKE_CUDA_COMPILER}"
echo "CMAKE_CUDA_COMPILER: ${CMAKE_CUDA_COMPILER}" >> ${outfile}
echo "=============================================" >> ${outfile}

echo "python3 ./setup.py bdist_wheel --cmake-only --verbose"
python3 ./setup.py bdist_wheel --cmake-only --verbose >> ${outfile} 2>&1

echo "Fixing bad compiler flags from CMake ..."
echo "Fixing bad compiler flags from CMake ..." >> ${outfile} 2>&1
listfile="/tmp/badcompilerflags.$$"
cat /dev/null > ${listfile}

find . -type f -name "*.make" -print >> ${listfile} 2>&1

while read -r line
do
  cp -fp ${line} "${line}.orig"
  sed -i 's#\"-g -O2\"#-g -O2#g' ${line}
  touch -r "${line}.orig" -acm ${line}
  rm -f "${line}.orig"
done < ${listfile}

while read -r line
do
  cp -fp ${line} "${line}.orig"
  sed -i 's#-O2#-O3#g' ${line}
  sed -i 's#-O1#-O3#g' ${line}
  sed -i 's#-std=c99#-std=c11#g' ${line}
  sed -i 's#--expt-relaxed-constexpr#-O3 --expt-relaxed-constexpr#g' ${line}
  sed -i 's#-fvisibility-inlines-hidden##g' ${line}
  sed -i 's#-fvisibility=hidden##g' ${line}
  sed -i 's#-msse2##g' ${line}
  sed -i 's#-Wl,--pic-executable##g' ${line}
  sed -i 's#-D_GLIBCXX_USE_CXX11_ABI=1##g' ${line}
  sed -i 's#-D_GLIBCXX_USE_CXX11_ABI=0##g' ${line}
  sed -i 's#-D_GLIBCXX_USE_CXX11_ABI=##g' ${line}
  sed -i 's#-fno-color-diagnostics##g' ${line}
  sed -i 's#pthreadpool_interface#pthreadpool#g' ${line}
  touch -r "${line}.orig" -acm ${line}
  rm -f "${line}.orig"
done < ${listfile}

rm -f ${listfile}

echo "Fixing bad link flags from CMake ..."
echo "Fixing bad link flags from CMake ..." >> ${outfile} 2>&1

listfile="/tmp/link-relocations.$$"
cat /dev/null > ${listfile}

find . -type f -name "link.txt" -print >> ${listfile} 2>&1

while read -r line
do
  cp -fp ${line} "${line}.orig"
  sed -i 's#-Wl,--no-as-needed#-Wl,--as-needed#g' ${line}
  sed -i 's#-Wl,--whole-archive,#-Wl,--as-needed #g' ${line}
  sed -i 's#-Wl,--whole-archive#-Wl,--as-needed #g' ${line}
  sed -i 's#-Wl,--whole-archive#-Wl,--as-needed #g' ${line}
  sed -i 's#,--no-whole-archive# #g' ${line}
  sed -i 's#-Wl # #g' ${line}
  sed -i 's#-Wl,--no-whole-archive,#-Wl,--as-needed #g' ${line}
  sed -i 's#-Wl,--no-whole-archive#-Wl,--as-needed #g' ${line}
  sed -i 's#-Wl,--as-needed -Wl,--as-needed#-Wl,--as-needed#g' ${line}
  sed -i 's#"##g' ${line}
  sed -i 's#-Wl,--pic-executable##g' ${line}
  sed -i 's#-D_GLIBCXX_USE_CXX11_ABI=1##g' ${line}
  sed -i 's#-fno-color-diagnostics##g' ${line}
  sed -i 's#pthreadpool_interface#pthreadpool#g' ${line}
  sed -i 's#/usr/local/cuda-12.9/lib64/libcudart.so#/usr/lib64/libcuda.so /usr/local/cuda-12.9/lib64/libcudart.so /usr/lib64/libnccl.so#g' ${line}
  sed -i 's#-lcudart#/usr/local/cuda-12.9/lib64/libcudart.so#g' ${line}
  touch -r "${line}.orig" -acm ${line}
  rm -f "${line}.orig"
done < ${listfile}

rm -f ${listfile}

echo "Fixing bad Caffe2 Gloo link flags from CMake ..."
echo "Fixing bad Caffe2 Gloo link flags from CMake ..." >> ${outfile} 2>&1

echo "cd ${here}/build/caffe2"
cd ${here}/build/caffe2

listfile="/tmp/badgloocuda.$$"
cat /dev/null > ${listfile}

find . -type f -name 'link.txt' -print >> ${listfile} 2>&1

while read -r line
do
  echo "gloo caffe2 fix: ${line}" >> ${outfile} 2>&1
  cp -fp ${line} "${line}.orig"
  sed -i 's#\"##g' ${line}
  sed -i 's#-Wl,--as-needed ../lib/libc10_cuda.so#../lib/libgloo.so ../lib/libgloo_cuda.so ../lib/libc10.so ../lib/libc10_cuda.so#g' ${line}
  sed -i 's#/usr/local/cuda-12.9/lib64/libcudart.so#--Wl,--no-as-needed,../lib/libgloo.so --Wl,--no-as-needed,../lib/libgloo_cuda.so --Wl,--as-needed /usr/local/cuda-12.9/lib64/libcudart.so#g' ${line}
  sed -i 's#-lgloo #../lib/libgloo.so #g' ${line}
  sed -i 's#-lgloo_cuda #../lib/libgloo_cuda.so #g' ${line}
  touch -r "${line}.orig" -acm ${line}
  rm -f "${line}.orig"
done < ${listfile}

rm -f ${listfile}

cd ${here}

if [ ${use_system_onnx} -eq 0 ] ; then
  onnxdir="${here}/third_party/onnx/onnx"

  echo "Patching Torch ONNX Protobuf files ..."
  for file in \
    onnx-data_onnx_torch.pb.h \
    onnx-data.pb.h \
    onnx-ml.pb.h \
    onnx_onnx_torch-ml.pb.h \
    onnx-operators-ml.pb.h \
    onnx-operators_onnx_torch-ml.pb.h
  do
    if [ -e "${onnxdir}/${file}" ] ; then
      echo "Patching ONNX file ${file} ...."
      cp -fp "${onnxdir}/${file}" "${onnxdir}/${file}.orig"
      sed -i 's#ONNX_API ##g' "${onnxdir}/${file}"
      touch -r "${onnxdir}/${file}.orig" -acm "${onnxdir}/${file}"
    fi
  done
fi

echo "Configuration Done."

echo "/usr/local/bin/pip3 --python /usr/bin/python3 wheel --debug --no-build-isolation --verbose ."
echo "/usr/local/bin/pip3 --python /usr/bin/python3 wheel --debug --no-build-isolation --verbose ." >> ${build_outfile} 2>&1
/usr/local/bin/pip3 --python /usr/bin/python3 wheel --debug --no-build-isolation --verbose . >> ${build_outfile} 2>&1

