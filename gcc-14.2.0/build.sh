# /bin/bash

# Install build dependencies
sudo apt update
sudo apt install build-essential libgmp3-dev libmpfr-dev libmpc-dev flex bison zlib1g-dev -y

# Download gcc 14.2.0 source code & prepare build directory
wget https://mirror.twds.com.tw/gnu/gcc/gcc-14.2.0/gcc-14.2.0.tar.gz
tar zxvf ./gcc-14.2.0.tar.gz
mkdir ./gcc-14.2.0-build
cd gcc-14.2.0-build
../gcc-14.2.0/configure \
  --prefix=/usr/local/gcc-14.2.0 \
  --enable-languages=c,c++ \
  --disable-multilib

# Compile and install gcc 14.2.0
make -j$(nproc)
sudo make install

# Update alternatives
sudo update-alternatives --install /usr/bin/gcc gcc /usr/local/gcc-14.2.0/bin/gcc 100
sudo update-alternatives --install /usr/bin/g++ g++ /usr/local/gcc-14.2.0/bin/g++ 100
sudo update-alternatives --config gcc
sudo update-alternatives --config g++

# Check gcc & g++ version
# If gcc & g++ version both are not 14.2.0, please check the installation process.
# Check them together

if gcc --version | grep -q "14.2.0" && g++ --version | grep -q "14.2.0"; then
  echo "GCC and G++ have been successfully installed and are version 14.2.0."
else
  echo "GCC and/or G++ installation failed or versions are not as expected."
fi

sudo touch /etc/ld.so.conf.d/gcc-14.conf
sudo sh -c 'echo /usr/local/gcc-14.2.0/lib64 > /etc/ld.so.conf.d/gcc-14.conf'
sudo ldconfig
