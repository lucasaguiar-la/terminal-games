# Instalador de Jogos de Terminal

Script Bash para instalar, em sistemas baseados em Debian/Ubuntu, um conjunto fixo de jogos executáveis no terminal.

## Requisitos

- Linux com gerenciador de pacotes `apt` (Debian, Ubuntu e derivados)
- Acesso root (o script deve ser executado com `sudo` ou como root)
- Conexão com a internet para `apt update` e download dos pacotes

## Conteúdo instalado

| Jogo            | Pacote APT        | Comando           |
|-----------------|-------------------|-------------------|
| Space Invaders  | `ninvaders`       | `ninvaders`       |
| Pac-Man         | `pacman4console`  | `pacman4console`  |
| Snake           | `nsnake`          | `nsnake`          |
| Greed           | `greed`           | `greed`           |
| Moon Buggy      | `moon-buggy`      | `moon-buggy`      |
| Sudoku          | `nudoku`          | `nudoku`          |

## Uso

1. Clone ou copie o repositório.
2. Execute o script com privilégios elevados:

```bash
sudo bash terminal_games.sh
```

O script realiza, em sequência:

1. Verificação de execução como root
2. `apt update`
3. Instalação dos pacotes listados acima (`apt install -y`)
4. Criação do arquivo `games.txt` no diretório de trabalho atual, com o mapeamento jogo → comando
5. Exibição do conteúdo de `games.txt` no terminal

## Arquivo gerado

`games.txt` é criado no diretório a partir do qual o script foi executado. Contém a lista dos jogos instalados e o comando correspondente para cada um. Use-o como referência rápida após a instalação.

## Estrutura do projeto

```
.
├── terminal_games.sh   # Script principal de instalação
├── games.txt           # Gerado após a execução
└── README.md
```

## Comportamento e limitações

- **Plataforma:** pensado para ambientes com `apt`. Não funciona em distribuições que usam apenas `dnf`, `pacman` ou outros gerenciadores.
- **Permissões:** sem root, o script encerra com mensagem de erro e código de saída 1.
- **Pacotes:** nomes e disponibilidade dependem dos repositórios configurados no sistema. Falhas de `apt install` interrompem a execução conforme o comportamento padrão do APT.
- **Personalização:** a lista de jogos está definida no array `JOGOS` dentro de `terminal_games.sh`. Para incluir ou remover títulos, edite esse array e o bloco de texto em `games.txt` (heredoc no script).

## Utilização em outros sistemas

Caso queira instalar por meio de outros gerenciadores de pacotes (pacman, pkg, dnf, etc.) basta editar o script substituindo o `apt` pelo comando desejável, ou apenas copiar e colar os comandos abaixo:

> Pacman (Arch Linux / Manjaro)
```
sudo pacman -Syu
sudo pacman -S ninvaders pacman4console nsnake greed moon-buggy nudoku
```
<br>

> Termux (Android)
```
pkg update
pkg install ninvaders pacman4console nsnake greed moon-buggy nudoku
```
<br>

> Homebrew (macOS / Linux)
```
brew update
brew install ninvaders pacman4console nsnake greed moon-buggy nudoku
```
<br>

## Recomendações

Quer rodar esses jogos em qualquer lugar? Confira este repositório sobre como adaptar um ambiente Linux no Android: [LinuxAndroid](https://github.com/lucasaguiar-la/LinuxAndroid).

Se você tem um celular antigo parado, também escrevi um artigo explicando por que [seu Android antigo não morreu](https://medium.com/@lucas.aguiar.ads/seu-android-antigo-n%C3%A3o-morreu-voc%C3%AA-s%C3%B3-ainda-n%C3%A3o-instalou-linux-nele-b8ed50dc3ff7).
