#!/bin/bash

# Mendefinisikan variabel nama lengkap
name="Teguh Muhammad Harits"

# Menampilkan salam pembuka
echo "Hello, my name is ${name}"
echo ""

# Inisialisasi counter untuk perulangan
count=1

# Perulangan while agar script dijalankan 3 kali
while [ $count -le 3 ]
do
    # Menampilkan informasi iterasi
    echo "===== Iterasi ke-$count ====="
    echo ""

    # Menampilkan penggunaan memory dalam satuan MB
    echo "Menampilkan ukuran memory (dalam MB):"
    free -m
    echo ""

    sleep 1

    # Menampilkan penggunaan disk dalam satuan GB
    echo "Menampilkan penggunaan disk (dalam GB):"
    df -BG
    echo ""

    sleep 1

    # Menampilkan Filesystem dan Use% tanpa tmpfs dan udev
    echo "Menampilkan Filesystem dan Use% (tanpa tmpfs):"
    df -h | awk 'NR==1 || ($1 !~ /tmpfs/ && $1 !~ /udev/) {print $1, $5}'
    echo ""

    sleep 1

    # Menambah counter
    count=$((count + 1))
done
