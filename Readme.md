# Overview:
A simple, efficient and effective [Neovim](https://neovim.io) customization meant primarily for development of large C++ projects using:
1. [Clangd](https://clangd.llvm.org) as the [Language Server Protocol (LSP)](https://microsoft.github.io/language-server-protocol/) server.
1. [Git](https://git-scm.com) as the [Version Control System](https://en.wikipedia.org/wiki/Version_control).
1. [Github Copilot CLI](https://github.com/features/copilot) for Generative AI bells and whistles.

# Usage Guide:
## Installation:

1. Install the latest version of Neovim (and optionally, a GUI like [Neovide](https://neovide.dev)).
   1. Ensure that Neovim is added to your 'PATH' environment variable.

1. Install the following software and ensure that their binaries are accessible via your 'PATH' environment variable:
   1. [Git](https://git-scm.com/downloads) and [Curl](https://curl.se/download.html) (on Windows, installing the official Git distribution also installs Curl).
   1. [Python (64-bit)](https://www.python.org/downloads).
      1. Install [Python's](https://www.python.org) 'Neovim' package:
         ```bash
         pip install neovim
         ```
   1. [Node.js](https://nodejs.org/en/download) for [Github Copilot](https://github.com/github/copilot.vim), [Codecompanion](https://codecompanion.olimorris.dev/getting-started) and other packages.
   1. [Github Copilot CLI](https://github.com/features/copilot/cli).
      ```bash
      winget install GitHub.Copilot
      ```
   1. [Clangd-mcp-server](https://github.com/felipeerias/clangd-mcp-server).
      1. Right now, this package cannot be installed via npm (and hence, we cannot automatically install it within Neovim).
      2. Until this package becomes available via npm, install it manually by executing commands in a directory where you want the MCP server to be installed:
         ```bash
         git clone https://github.com/felipeerias/clangd-mcp-server.git
         cd clangd-mcp-server
         npm install && npm run build && npm link
         ```
   1. For [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) plugin (a Neovim plugin that manages [Tree-sitter](https://github.com/tree-sitter/tree-sitter) and its parsers:
      1. The latest [Tree-sitter CLI](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md) binary should be available in your system's 'PATH'.
         * On Windows, enter command:
           ```bash
           winget install tree-sitter.tree-sitter-cli
           ```
      1. A C/C++ compiler is required in your system's 'PATH' - see [this page](https://docs.rs/cc/latest/cc/#compile-time-requirements) for Rust's C/C++ requirement.
         * On Windows, we have a few options for installing the required compilers:
           * [Microsoft Visual Studio](https://visualstudio.microsoft.com) - even the free "Community Edition" will suffice.
             * There is no need to add 'cl.exe' to the 'PATH' environment variable. Treesitter somehow seems to find the header files it needs from the VS installation directory.
           * As part of your [Cygwin](https://www.cygwin.com/) installation.
           * [MSys2](https://www.msys2.org/) UCRT64 environment. Read the detailed instructions on this page to correctly install the compilers.
           * [Clang C/C++ compiler](https://releases.llvm.org/download.html) - avoid this if possible. Read [this](https://github.com/nvim-treesitter/nvim-treesitter/wiki/Windows-support#llvm-clang) for details.
             * For some reason, the Treesiter plugin cannot find standard C/C++ header files with the LLVM Clang installation ([read this](https://clangd.llvm.org/troubleshooting#cant-find-standard-library-headers-map-stdioh-etc)).
             * Hence, install [Microsoft Visual Studio](https://visualstudio.microsoft.com) (even the free "Community Edition" will suffice).
             * There is no need to add 'cl.exe' to the 'PATH' environment variable. Treesitter somehow seems to find the header files it needs from the VS installation directory.
   1. For the [snacks.nvim](https://github.com/folke/snacks.nvim) picker:
        1. [RipGrep](https://github.com/BurntSushi/ripgrep).
           * On Windows, enter command:
             ```bash
             winget install BurntSushi.ripgrep.MSVC
             ```
        1. [Fd](https://github.com/sharkdp/fd).
           * On Windows, enter command:
             ```bash
             winget install sharkdp.fd
             ```
1. Clone/copy the files of this repository into any directory of your choice.

1. Install a [Nerd Font](https://www.nerdfonts.com) and configure Neovim to use it:
   1. Specify the font by modifying the line containing: 'vim.opt.guifont' in: 'lua/config/options.lua'.
   1. The default font used in this configuration:
      1. Linux: the default terminal font is used (might not be a "Nerd Font"!).
      1. Windows: [Cascadia Code](https://github.com/microsoft/cascadia-code/wiki/Installing-Cascadia-Code) which is installed automatically along with [Microsoft Terminal](https://github.com/microsoft/terminal).
         * The version bundled with Windows terminal is not a "Nerd Font" as it lacks many glyphs, but it is just enough to get the job done.
         * There is "Nerd Font" version of "Cascadia Code", but it needs to be installed separately and I haven't tested it.
         * I highly recommend you to install a different "Nerd Font". My favourite is: [JuliaMono Nerd Font](https://github.com/mietzen/juliamono-nerd-font).

1. Invoke a Bash shell with access to Git (on Windows, this is called: "Git Bash"):
   1. Navigate to the directory where the cloned files are located.
   1. Execute the script:
      ```bash
      NvimConfigure.sh
      ```
   1. Troubleshooting on Linux - if Bash complains that the script file was not found even though the file exists in the directory:
      * Change the file encoding of the shell script from DOS to Unix using command:
      ```bash
      dos2unix NvimConfigure.sh
      ```
      * Set execute permissions on the shell script by executing command:
      ```bash
      chmod +x NvimConfigure.sh
      ```
1. Invoke Neovim (on Windows, from within a shell with administrator privilages) - it should automatically start installing plugins using the [Lazy.nvim](https://github.com/folke/lazy.nvim) plugin manager.
   1. Subsequent invocation of Neovim on Widows do not need administrator privilages unless when new Tree-sitter parsers are compiled and installed.
   1. In the Lazy.nvim plugin manager GUI, key in: ```Shift + U``` multiple times to update all installed plugins.
   1. Exit Lazy.nvim by entering: ```:q```.
   1. Authenticate Github Copilot by entering command: ```:Copilot auth``` and following on-screen instructions.

1. Execute command ```:checkhealth```
   1. This shows you a list of missing/broken/incompatible dependencies (other programs) that need to be resolved for Neovim to work.
   1. Resolve those issues.
   1. Restart Neovim.

## Periodic post-install and miscellaneous operations:
1. Installing and updating Tree-sitter parsers for various file-types:
   1. To install a Tree-sitter parser for a new source file type, execute the following command in nvim:
      ```bash
      :TSInstall <source_type>
      ```
   1. To update all installed Tree-sitter parsers, execute the following command in nvim:
      ```bash
      :TSUpdate
      ```

1. Update plugins:
   1. Invoke Lazy.nvim by entering command: ```:Lazy``` and key in: ```Shift + U``` to update all installed plug-ins.

1. Update [Mason's](https://github.com/mason-org/mason.nvim) (a package manager for Neovim dependencies) registry:
   1. Enter command: ```:MasonUpdate``` to update the Mason registry (a package manager for LSP servers, linters, etc.).

1. Installing a LSP Server for any source file type.
   1. Note: The Clangd LSP server is installed by default for C/C++.
   1. To install LSP servers of other pragramming languages:
      1. Open any source file (with the appropriate file extension) in Neovim.
      1. Execute command: ```:LspInstall``` - this installs the Language Server required for the type of file currently open.
         * You can also manually install LSP servers for any other programming language by navigation within the Mason window (invoked by entering command: ```:Mason```) and by typing: ```i``` (type: ```g?``` within the Mason window for more help).

# Notes:
1. We have retained the default 'leader' key: '\\'. If you want to change it to the more popular: SPACE, you can do so in file: 'lua/config/options.lua'.
1. In this Neovim configuration, we don't install any plugins for DAPs, linters and formatters. Mason is used to install and manage LSP servers only.
