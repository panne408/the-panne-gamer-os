#!/bin/bash
echo "==================================================="
echo "   INSTALANDO THE PANNE GAMER OS - EDICION PRO    "
echo "==================================================="
sudo pacman -S --needed --noconfirm konsole dolphin steam gamemode lib32-gamemode gamescope mangohud lib32-mangohud git fastfetch python-psutil python-pygame zram-generator vulkan-radeon lib32-vulkan-radeon mesa lib32-mesa cpupower
sudo cp panne-turbo panne-consola panne-panel /usr/local/bin/
sudo chmod +x /usr/local/bin/panne-*
mkdir -p ~/.config/fastfetch ~/Escritorio
cp logo.txt config.jsonc ~/.config/fastfetch/
cp PannePanel.desktop ~/Escritorio/ && chmod +x ~/Escritorio/PannePanel.desktop
sudo sed -i "s/NAME=\"Arch Linux\"/NAME=\"The Panne Gamer OS\"/" /etc/os-release
sudo sed -i "s/PRETTY_NAME=\"Arch Linux\"/PRETTY_NAME=\"The Panne Gamer OS\"/" /etc/os-release
printf "[zram0]\nzram-size = ram / 2\ncompression-algorithm = zstd\n" | sudo tee /etc/systemd/zram-generator vulkan-radeon lib32-vulkan-radeon mesa lib32-mesa cpupower.conf > /dev/null
printf "vm.swappiness=10\nvm.vfs_cache_pressure=50\nnet.core.default_qdisc=fq\nnet.ipv4.tcp_congestion_control=bbr\n" | sudo tee /etc/sysctl.d/99-panne-gamer.conf > /dev/null
sudo sysctl --system > /dev/null
sudo systemctl daemon-reload && sudo systemctl start /dev/zram0
plasma-apply-lookandfeel -a org.kde.breezedark.desktop 2>/dev/null
echo "¡THE PANNE GAMER OS INSTALADO Y OPTIMIZADO AL 100%!"
