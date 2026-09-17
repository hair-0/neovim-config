# Neovim Config

基于 [lazy.nvim](https://github.com/folke/lazy.nvim) 的个人 Neovim 配置,全部使用 Lua 编写。

## ✨ 特性

- **lazy.nvim 插件管理**:按需懒加载、自动安装、内置插件管理 UI
- **bufferline**:标签页式 buffer 栏,支持图标和文件类型着色
- **nvim-tree**:文件树(悬浮/侧边),支持 git 状态图标
- **nvim-gdb**:在 Neovim 内进行 GDB 图形化调试
- **vim-glsl**:GLSL(顶点/片元着色器等)语法高亮
- 相对行号、光标行高亮、80 列参考线、终端内 `Esc` 返回普通模式等基础优化

## 📁 目录结构

```
.
├── init.lua                 # 入口,加载 basic / keybindings / plugins
├── lazy-lock.json           # 插件版本锁定文件
└── lua/
    ├── basic.lua            # 基础设置(行号、缩进、窗口等)
    ├── keybindings.lua      # 快捷键
    ├── plugins.lua          # lazy.nvim 引导与插件注册
    └── plugins/
        ├── bufferline.lua   # bufferline 插件配置
        ├── nvim-tree.lua    # nvim-tree 插件配置
        ├── nvim-gdb.lua     # nvim-gdb 插件配置
        └── vim-glsl.lua     # vim-glsl 插件配置
```

## ⚙️ 环境要求

| 依赖 | 版本要求 | 说明 |
| --- | --- | --- |
| Neovim | **>= 0.9.0**(推荐最新 stable) | bufferline 需 0.8+,nvim-tree 需 0.9+,请勿使用发行版自带的旧版(如 Debian 的 0.6.x) |
| Git | >= 2.19 | lazy.nvim 的 partial clone 需要 |
| Nerd Font(可选) | - | 用于显示 bufferline / nvim-tree 的图标 |
| gdb / lldb(可选) | - | 仅使用 nvim-gdb 调试时需要:`sudo apt install gdb` |
| python3 + pynvim(可选) | - | 仅使用 nvim-gdb 的 Python 调试时需要:`python3 -m pip install pynvim` |

## 🚀 安装

```bash
# 1. 备份并移除旧的配置(如有)
mv ~/.config/nvim ~/.config/nvim.bak

# 2. 将本配置放到 ~/.config/nvim
git clone https://github.com/hair-0/neovim-config.git ~/.config/nvim
# 或直接复制本目录:cp -r /path/to/neovim-config ~/.config/nvim

# 3. 启动 nvim,首次启动会自动安装 lazy.nvim 及所有插件
nvim
```

插件安装完成后即可使用。常用插件管理命令:

| 命令 | 说明 |
| --- | --- |
| `:Lazy` | 打开插件管理界面 |
| `:Lazy update` | 更新插件并写入 `lazy-lock.json` |
| `:Lazy clean` | 移除不再使用的插件 |
| `:checkhealth` | 检查环境与插件健康状况 |

## 🔌 插件列表

| 插件 | 用途 | 加载方式 |
| --- | --- | --- |
| [lazy.nvim](https://github.com/folke/lazy.nvim) | 插件管理器 | 启动时 |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer 标签栏 | 启动后懒加载 |
| [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) | 文件树 | 调用命令时 |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | 文件类型图标 | 随依赖插件 |
| [nvim-gdb](https://github.com/sakhnik/nvim-gdb) | GDB 调试 | 调用命令时 |
| [vim-glsl](https://github.com/tikhomirov/vim-glsl) | GLSL 语法高亮 | 打开着色器文件时 |

## ⌨️ 快捷键

| 按键 | 模式 | 功能 |
| --- | --- | --- |
| `<A-h>` / `<A-l>` | Normal | 切换到上一个 / 下一个 buffer |
| `<A-w>` | Normal | 关闭当前 buffer |
| `<A-t>t` | Normal | 打开 / 关闭文件树(NvimTreeToggle) |
| `<Esc>` | Terminal | 退出终端模式,回到普通模式 |

> 注:`<A-*>` 键位在部分终端(WSL、Tmux、远程终端)下可能被拦截,需要先在终端中开启 "Meta/Alt 发送 ESC" 或做相应映射。

### nvim-gdb 调试快捷键

nvim-gdb 使用插件默认键位,进入调试会话后可用:

| 按键 | 功能 |
| --- | --- |
| `<F5>` | 继续运行 |
| `<F8>` | 切换断点 |
| `<F9>` | 表达式求值 |
| `<F10>` / `<F11>` / `<F12>` | 单步跳过 / 单步进入 / 完成函数 |

启动调试:`:GdbStart gdb -q ./a.out`(详见 `:help nvimgdb`)。

## 🧰 其他配置说明

- 缩进:4 空格,`shiftwidth` 跟随 `tabstop`
- `colorcolumn = 80`:在 80 列显示参考线
- 窗口:新窗口默认在下方 / 右侧打开(`splitbelow` / `splitright`)
- 文件在外部被修改时自动重载(`autoread`)
