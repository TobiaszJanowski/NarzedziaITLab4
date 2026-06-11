#!/bin/bash

show_help() {
    echo "Dostępne opcje:"
    echo "  --date, -d      : Wyświetla dzisiejszą datę"
    echo "  --logs, -l [n]  : Tworzy n plików log (domyślnie 100)"
    echo "  --error, -e [n] : Tworzy n plików error (domyślnie 100)"
    echo "  --init          : Klonuje repo i ustawia PATH"
    echo "  --help, -h      : Wyświetla tę pomoc"
}

case "$1" in
    --date | -d)
        date
        ;;
    --logs | -l)
        n=${2:-100}
        for i in $(seq 1 $n); do
            echo "Plik: log$i.txt, Skrypt: skrypt.sh, Data: $(date)" > "log$i.txt"
        done
        echo "Utworzono $n plików log."
        ;;
    --error | -e)
        n=${2:-100}
        mkdir -p error
        for i in $(seq 1 $n); do
            echo "Plik: error$i.txt, Skrypt: skrypt.sh, Data: $(date)" > "error/error$i.txt"
        done
        echo "Utworzono $n plików error w folderze error/."
        ;;
    --init)
        git clone https://github.com/TobiaszJanowski/NarzedziaITLab4.git
        export PATH=$PATH:$(pwd)
        echo "Repozytorium sklonowane, ścieżka dodana do PATH."
        ;;
    --help | -h | *)
        show_help
        ;;
esac