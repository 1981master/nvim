# 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

# Neovim Configuration with LazyVim and Java LSP

This repository contains a fully portable Neovim setup for Java development using LazyVim and JDTLS.

---

## Prerequisites

Before using this configuration on a new machine, you need to install the following:

1. **Java 21+**
   - Required by JDTLS language server.
   - Download: [Oracle Java 21](https://www.oracle.com/java/technologies/downloads/#java21)
   - Set `JAVA_HOME` to your installation path.
   - Add `%JAVA_HOME%\bin` to your system `PATH`.

2. **Git**
   - Required for `gitsigns.nvim` and plugin updates.
   - Install via [Git for Windows](https://git-scm.com/download/win) or `winget install Git.Git`.

3. **JDTLS Language Server**
   - Download JDTLS: [JDTLS 1.50.0](https://download.eclipse.org/jdtls/milestones/1.50.0/)
   - Extract to: `C:\Users\Mohammed\jdtls`
   - Ensure `lua/plugins/lsp/java.lua` points to this folder:

     ```lua
     local jdtls_path = "C:\\Users\\Mohammed\\jdtls"
     ```

---

## Setup on a New Machine

1. Clone this repo to your Neovim config folder:

```powershell
git clone <your-repo-url> $env:LOCALAPPDATA\nvim

:Lazy sync
:LspInfo
## make sure jdtls in Mason. 
:Mason 


1️⃣ Basic setup

If you clone your Neovim repo into the proper location:

Windows: %LOCALAPPDATA%\nvim

Linux/macOS: ~/.config/nvim

Then when you open nvim, it will:

Load init.lua

Load all plugin configs in lua/

Load LazyVim and your plugin specs

2️⃣ System dependencies

Some things cannot be stored in the repo:

Java 21 (required by JDTLS)

JDTLS language server (your manual download, e.g., C:\Users\Mohammed\jdtls)

Git (needed for gitsigns.nvim)

Optional: Maven or Gradle for project builds

Without these, your LSP or Git-related features won’t work fully.

3️⃣ Plugin installation

After cloning, you should run:

:Lazy sync


This downloads all plugins listed in your LazyVim and custom plugin specs.

4️⃣ Paths in configs

Make sure absolute paths in java.lua or elsewhere are valid on the new machine (like jdtls_path).

Alternatively, you can store JDTLS in a relative path inside your repo and reference it like:

local jdtls_path = vim.fn.stdpath("data") .. "\\jdtls"


This way it works on any machine.

✅ Summary:

Clone repo → :Lazy sync → Neovim loads everything.

Manual system dependencies must be installed separately.

Adjust paths if needed for JDTLS or other tools.
