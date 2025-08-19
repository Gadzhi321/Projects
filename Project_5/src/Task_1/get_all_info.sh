#!/bin/bash

if [[ $EUID -ne 0 ]]; then
	echo "ERROR"
	exit 1
fi

echo "Установленные пакеты в системе" >> info.txt
apt list --installed >> info.txt
echo "Запущенные процессы" >> info.txt
ps aux >> info.txt
echo "Открытые порты" >> info.txt
ss -tuln >> info.txt
echo "Установка cowsay и sl" >> info.txt
apt install cowsay -y >> info.txt
apt install sl -y >> info.txt
echo "Версия ядра и операционной системы" >> info.txt 
uname -o >> info.txt
uname -r >> info.txt
tar -cvf OS_RESULT.tar info.txt
