# 0) Gerekli paketler (eksikse kurar)
apt update
apt install -y build-essential cmake git pkg-config libsodium-dev libssl-dev zlib1g-dev

# 1) Kaynağa geç / varsa güncelle; yoksa yeniden klonla
mkdir -p /usr/local/src
if [ ! -d /usr/local/src/softether/.git ]; then
  rm -rf /usr/local/src/softether
  git clone --recursive https://github.com/SoftEtherVPN/SoftEtherVPN.git /usr/local/src/softether
fi
cd /usr/local/src/softether
git submodule update --init --recursive

# 2) Temiz bir build
rm -rf build
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j"$(nproc)"

# 3) Kur (ikililer /usr/local/libexec/softether altına düşecek)
cmake --install build

# 4) Boyutları kontrol (artık küçük olmamalı; MB mertebesinde olmalı)
ls -lh /usr/local/libexec/softether/vpnserver /usr/local/libexec/softether/vpncmd /usr/local/libexec/softether/hamcore.se2
