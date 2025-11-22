#!/data/data/com.termux/files/usr/bin/bash

echo "=== ĐANG CÀI ĐẶT MINECRAFT BEDROCK SERVER 1.21.93.1 ==="

# Cập nhật Termux
pkg update -y && pkg upgrade -y

# Cài gói cần thiết
pkg install wget unzip screen -y

# Tạo thư mục server
mkdir -p ~/bedrock
cd ~/bedrock

# Tải Bedrock server
echo "=== ĐANG TẢI BEDROCK SERVER ==="
wget -O bedrock.zip https://www.minecraft.net/bedrockdedicatedserver/bin-linux/bedrock-server-1.21.93.1.zip

# Giải nén file
unzip -o bedrock.zip

# Cho phép chạy server
chmod +x bedrock_server

# Chấp nhận EULA
echo "eula=true" > eula.txt

# Tạo file start.sh
cat > start.sh <<EOF
#!/bin/bash
cd ~/bedrock
LD_LIBRARY_PATH=. ./bedrock_server
EOF

chmod +x start.sh

echo "=== SETUP HOÀN TẤT ==="
echo "Chạy server bằng: ./start.sh"
