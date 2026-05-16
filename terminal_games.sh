#!/bin/bash

GUIA="games.txt"

JOGOS=(
    "ninvaders"
    "pacman4console"
    "nsnake"
    "greed"
    "moon-buggy"
    "nudoku"
)

echo "=================================================="
echo "   			        Jogos de terminal      			      "
echo "=================================================="

if [ "$EUID" -ne 0 ]; then
  echo "[-] Erro: Por favor, execute este script como root ou usando sudo."
  echo "Exemplo: sudo bash $0"
  exit 1
fi

echo "[+] Atualizando a lista de pacotes..."
apt update -y

echo "[+] Instalando os jogos..."
apt install -y "${JOGOS[@]}"

echo "[+] Gerando o arquivo de guia: $GUIA..."

cat << EOF > "$GUIA"
==================================================
           JOGOS DE TERMINAL INSTALADOS           
==================================================
Para jogar qualquer um dos jogos abaixo, basta 
digitar o comando correspondente no terminal:

[Jogo]          -> [Comando de Execução]
--------------------------------------------------
Space Invaders  -> ninvaders
Pacman          -> pacman4console
Snake           -> nsnake
Greed           -> greed
Moon Buggy      -> moon-buggy
Sudoku          -> nudoku
--------------------------------------------------
Divirta-se!
==================================================
EOF

echo "[+] Instalação concluída com sucesso!"
echo "[+] O arquivo '$GUIA' foi criado."
echo "=================================================="
echo ""

cat "$GUIA"