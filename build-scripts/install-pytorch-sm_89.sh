#!/bin/bash

if [ -e /etc/profile.d/modules.sh ] ; then
  echo ""source /etc/profile.d/modules.sh""
  source /etc/profile.d/modules.sh
fi

/usr/bin/gcc --version
/usr/bin/g++ --version

pytorch_version="2.11.0"
pytorch_short_version="2.11"
here="`pwd`"
topdir="`dirname ${here}`"
destdir="${topdir}/install-pytorch-sm89"
srcdir="${topdir}/pytorch-${pytorch_version}"
libdir="${here}/lib"
tarball="${here}/pytorch-${pytorch_version}-libdir.tar"
xztarball="${tarball}.xz"
install_output="${here}/pytorch-sm-89-install.out"

export CUDATOP="/usr/local/cuda-12.9"
export CUDA_MAJOR=12
export CUDA_MINOR=9
export PATH="${CUDATOP}/bin:/usr/lib64/openmpi/bin:/usr/bin:/usr/sbin:/usr/local/bin:${PATH}"
export LD_LIBRARY_PATH="/usr/local/cuda-12.9/lib64:/usr/local/cuda-12.9/targets/x86_64-linux/lib"
export DESTDIR="${destdir}"
unset CUDA_FORCE_PTX_JIT

if [ -f /usr/bin/ccache ] ; then
  ccache --clear
else
  echo "Yay! We're NOT using ccache!"
fi

module load mpi/openmpi-x86_64

if [ ! -d ${destdir} ] ; then
  mkdir -p ${destdir}
fi

cat /dev/null > ${install_output}
echo "Running: gmake DESTDIR=${DESTDIR} install >> ${install_output} 2>&1"
gmake DESTDIR=${DESTDIR} install >> ${install_output} 2>&1

if [ -f ${here}/${tarball} ] ; then
  echo "rm -f ${here}/${tarball}"
  rm -f ${here}/${tarball}
fi

if [ -f ${xztarball} ] ; then
  echo "rm -f ${xztarball}"
  rm -f ${xztarball}
fi

echo "tar cf ${tarball} lib"
tar cf ${tarball} lib

if [ ! -e ${tarball} ] ; then
  echo "tarball was not created."
  exit 1
fi

echo "cd ${here}"
cd ${here}

echo "xz -z -T 4 ${tarball}"
xz -z -T 4 ${tarball}

if [ ! -e ${xztarball} ] ; then
  echo "xz compressed tarball was not created."
  exit 1
fi

echo "cp -fp ${xztarball} ${destdir}/"
cp -fp ${xztarball} ${destdir}/

