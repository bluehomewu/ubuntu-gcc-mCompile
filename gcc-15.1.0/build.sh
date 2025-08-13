# /bin/bash

# Install build dependencies
sudo apt update
sudo apt install build-essential libgmp3-dev libmpfr-dev libmpc-dev flex bison zlib1g-dev -y

# Download gcc 15.1.0 source code & prepare build directory
wget https://mirror.twds.com.tw/gnu/gcc/gcc-15.1.0/gcc-15.1.0.tar.gz
tar zxvf ./gcc-15.1.0.tar.gz
mkdir ./gcc-15.1.0-build
cd gcc-15.1.0-build
../gcc-15.1.0/configure \
  --prefix=/usr/local/gcc-15.1.0 \
  --enable-languages=c,c++ \
  --disable-multilib

# Compile and install gcc 15.1.0
make -j$(nproc)
sudo make install

# Update alternatives
sudo update-alternatives --install /usr/bin/gcc gcc /usr/local/gcc-15.1.0/bin/gcc 100
sudo update-alternatives --install /usr/bin/g++ g++ /usr/local/gcc-15.1.0/bin/g++ 100
sudo update-alternatives --config gcc
sudo update-alternatives --config g++

# Check gcc & g++ version
# If gcc & g++ version both are not 15.1.0, please check the installation process.
# Check them together

if gcc --version | grep -q "15.1.0" && g++ --version | grep -q "15.1.0"; then
  echo "GCC and G++ have been successfully installed and are version 15.1.0."
else
  echo "GCC and/or G++ installation failed or versions are not as expected."
fi

sudo touch /etc/ld.so.conf.d/gcc-15.conf
sudo sh -c 'echo /usr/local/gcc-15.1.0/lib64 > /etc/ld.so.conf.d/gcc-15.conf'
sudo ldconfig
