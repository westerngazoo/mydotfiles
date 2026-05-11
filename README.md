# mydotfiles

My *nix dot file configs.

## Layout

- `nvim/` — Neovim config (Lua, [lazy.nvim](https://github.com/folke/lazy.nvim))
- `kitty/` — kitty terminal config
- `.bashrc` — bash startup
- `init.vim` — legacy Neovim config (kept for reference)

## Install (Ubuntu)

### Prerequisites

```bash
sudo apt update
sudo apt install -y kitty git build-essential ripgrep fd-find unzip curl
```

Install a recent Neovim (>= 0.10 recommended for the lua diagnostic API):

```bash
# Pre-built tarball (latest stable)
curl -L https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz | sudo tar -xz -C /opt
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

Install a Nerd Font (Hack):

```bash
mkdir -p ~/.local/share/fonts
cd /tmp && curl -LO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Hack.zip
unzip -o Hack.zip -d ~/.local/share/fonts/Hack
fc-cache -f
```

### Symlink configs

```bash
git clone https://github.com/westerngazoo/mydotfiles.git ~/mydotfiles
mkdir -p ~/.config
ln -sfn ~/mydotfiles/nvim  ~/.config/nvim
ln -sfn ~/mydotfiles/kitty ~/.config/kitty
```

First `nvim` launch bootstraps lazy.nvim and installs all plugins.

## Cursor effects

Two layers of cursor animation:

1. **kitty** — `cursor_trail` in `kitty.conf` gives the terminal cursor a smooth GPU-accelerated trail (kitty 0.31+).
2. **smear-cursor.nvim** — gives the *Neovim* cursor a smear/trail across buffer movement, the closest terminal-side equivalent to neovide's sonic boom / torpedo effects.

True particle effects (sonic boom, ripple, wireframe) are exclusive to the GPU-rendered neovide GUI; they aren't possible inside a terminal grid. If you want those later, install neovide and the existing config will load fine inside it.

## Key bindings (highlights)

- Leader is `<Space>`.
- `<leader>n` / `<leader>N` — toggle / reveal in nvim-tree
- `<C-p>` — Telescope find files
- `<leader>fg` — Telescope live grep
- `<leader>w` — quick save
- `<leader>b` — toggle gitsigns blame line
- `gd`, `gr`, `K`, `<leader>rn`, `<leader>ca` — LSP nav / rename / code action
- `[d` / `]d` — prev / next diagnostic
- `<C-h/j/k/l>` — window switching
