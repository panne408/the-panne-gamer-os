#!/bin/bash
sudo cp panne-turbo panne-consola panne-panel /usr/local/bin/
sudo chmod +x /usr/local/bin/panne-*
mkdir -p ~/.config/fastfetch ~/Escritorio
cp logo.txt config.jsonc ~/.config/fastfetch/
cp PannePanel.desktop ~/Escritorio/ && chmod +x ~/Escritorio/PannePanel.desktop
echo "¡The Panne Gamer OS instalado con exito!"
