# vim-kanagawa

一个基于 Windows Terminal **Kanagawa** 色板设计的 Vim 配色方案，不依赖第三方 colorscheme 插件。

![preview](assets/preview.png)

- 真彩色（`termguicolors`）+ 256 色 cterm 兜底
- 配色与 WT 的 Kanagawa scheme 一一对应
- `vim-airline` 主题自动匹配，采用动态取色（参考 gruvbox）
- 可选开关：斜体、粗体、透明背景、行号背景、sign 列等
- 现代 Vim UI 支持：浮动窗口、弹窗、消息区、Pmenu 扩展、TabPanel、WinBar、NormalNC、诊断组等
- 内置终端：Vim `g:terminal_ansi_colors` / Neovim `g:terminal_color_0..15` 映射 WT 16 色
- 常见插件/文件类型支持：gitgutter、vim-fugitive、coc.nvim、ALE、fern、fzf、vim-sneak、vim-startify、vim-which-key、vista.vim、vim-markdown、diff、html、xml；以及 Python / Go / Lua / JSON / JavaScript / TypeScript / CSS 常用语法组

## 安装

### vim-plug

```vim
Plug 'bianle/vim-kanagawa'
```

保存后执行：

```vim
:PlugInstall
```

然后在 `vimrc` 中启用：

```vim
set termguicolors
colorscheme kanagawa
```

也可以配合环境变量使用（本仓库作者的 dotfiles 方式）：

```bash
export VIM_COLORSCHEME=kanagawa
```

### 本地开发路径

把本仓库放到任意目录后，可以直接用本地路径：

```vim
Plug '~/git/bianle/vim-kanagawa'
```

vim-plug 对 `~/` 开头的路径按本地插件处理，无需从 GitHub 克隆。

## Airline

`autoload/airline/themes/kanagawa.vim` 会被 `vim-airline` 根据 `g:colors_name` 自动匹配加载，无需手动设置 `g:airline_theme`。

它是动态主题：通过 `airline#themes#get_highlight2()` 从当前高亮组取色。修改 highlight 组后执行 `:AirlineTheme kanagawa` 或重新 `:colorscheme kanagawa` 即可刷新。

## 选项

在 `colorscheme kanagawa` **之前**设置：

| 变量 | 默认值 | 说明 |
|---|---|---|
| `g:kanagawa_bold` | `1` | 是否启用粗体 |
| `g:kanagawa_italic` | `1` | 是否启用斜体 |
| `g:kanagawa_underline` | `1` | 是否启用下划线 |
| `g:kanagawa_undercurl` | `1` | 是否启用波浪线（Spell/诊断） |
| `g:kanagawa_italic_comments` | `1` | 注释是否斜体 |
| `g:kanagawa_transparent` | `0` | `Normal` 背景透明 |
| `g:kanagawa_lineNr_bg` | `0` | `LineNr` 是否使用 `#2A2A37` 背景 |
| `g:kanagawa_invert_signs` | `0` | sign 是否反色 |
| `g:kanagawa_terminal_colors` | `1` | Neovim 内置终端使用 WT 16 色 |
| `g:kanagawa_indent_line` | `1` | 设置 indentLine 默认颜色（不覆盖用户已设置的值） |

示例：

```vim
let g:kanagawa_transparent = 1
let g:kanagawa_italic_comments = 0
colorscheme kanagawa
```

## 色板

来自 Windows Terminal 的 Kanagawa scheme：

| ANSI | 颜色 | ANSI | 颜色 |
|---|---|---|---|
| black | `#1F1F28` | brightBlack | `#2A2A37` |
| red | `#E82424` | brightRed | `#FF5D62` |
| green | `#76946A` | brightGreen | `#98BB6C` |
| yellow | `#FF9E3B` | brightYellow | `#E6C384` |
| blue | `#658594` | brightBlue | `#7FB4CA` |
| purple | `#957FB8` | brightPurple | `#D27E99` |
| cyan | `#9CABCA` | brightCyan | `#A3D4D5` |
| white | `#DCD7BA` | brightWhite | `#DCD7BA` |

`background = #1F1F28`，`foreground = #DCD7BA`，`selectionBackground = #2A2A37`，`cursorColor = #DCD7BA`。

## 目录结构

```
vim-kanagawa/
├── assets/preview.png
├── colors/kanagawa.vim
├── autoload/airline/themes/kanagawa.vim
├── doc/kanagawa.txt
├── README.md
└── LICENSE
```

## 许可

MIT
