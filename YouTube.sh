#!/bin/bash

echo -e "\e[31mDescargar música youtube\e[0m"

echo -e "\e[32mPor London\e[0m"

# Verificar si youtube-dl está instalado
if ! command -v youtube-dl &> /dev/null
then
    echo "youtube-dl no está instalado. Instalando..."
    pkg install -y youtube-dl
fi

# Solicitar el enlace del video de YouTube
read -p "Ingresa el enlace del video de YouTube: " video_link

# Descargar la música
youtube-dl -x --audio-format mp3 "$video_link"