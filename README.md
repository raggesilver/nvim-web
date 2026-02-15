# NvChad Web Development Configuration

**This is a specialized NvChad config for Vue.js/Nuxt web development!**

- The main nvchad repo (NvChad/NvChad) is used as a plugin by this repo.
- So you just import its modules, like `require "nvchad.options"`, `require "nvchad.mappings"`
- So you can delete the .git from this repo (when you clone it locally) or fork it :)

## Features

### LSP Support
- **vtsls** - TypeScript/JavaScript language server with Vue plugin support
- **vue_ls** (Volar) - Vue language server in hybrid mode
- **tailwindcss** - TailwindCSS language server with Vue support
- **emmet_language_server** - Emmet support for HTML/Vue templates
- **eslint** - ESLint integration
- **jsonls** & **yamlls** - JSON/YAML with SchemaStore support

### Debugging
- **nvim-dap** configured for JavaScript/TypeScript debugging
- Support for Node.js, Chrome/Edge, and Nuxt SSR debugging
- Vitest test debugging integration

### Testing
- **neotest** with Vitest adapter
- **neotest** with Playwright adapter

### Code Quality
- **conform.nvim** - Formatting with prettier and eslint_d
- **Comment.nvim** - Smart commenting for Vue/JSX with context awareness
- **nvim-ufo** - Advanced code folding

### Vue-Specific
- **vue-goto-definition.nvim** - Proper "go to definition" that skips components.d.ts
- Auto-import support
- TypeScript plugin integration for Vue SFC

### Other Tools
- **Copilot** & **CopilotChat** - AI-powered code completion
- **LazyGit** - Git integration
- **Telescope** - Fuzzy finder
- **nvim-tree** - File explorer

## Installation

1. Clone this repo to your Neovim config directory:
```bash
git clone <your-repo-url> ~/.config/nvim-web
```

2. Launch Neovim with this config:
```bash
NVIM_APPNAME=nvim-web nvim
```

3. Or create a launcher script (see neoweb.sh example)

## Credits

1) NvChad https://github.com/NvChad/NvChad
2) Lazyvim starter https://github.com/LazyVim/starter
