{ inputs, pkgs, ... }: {
  imports = [ inputs.nix4nvchad.homeManagerModules.default ];

  programs.nvchad = {
    enable = true;
    hm-activation = true;

    extraPackages = with pkgs; [
      nixd
      lua-language-server
      nixfmt
      racket
      ];

    extraPlugins = /* lua */ ''
      return {
        {
          "Olical/conjure",
          dir = "${pkgs.vimPlugins.conjure}",
          ft = { "clojure", "fennel", "python", "scheme" },
          lazy = true,
          init = function()
            -- Use --no-prim if you want full R5RS compliance allowing top-level primitive redefinition
            vim.g["conjure#mapping#prefix"] = ","
            vim.g["conjure#client#scheme#stdio#command"] = "plt-r5rs --no-prim"
            vim.g["conjure#client#scheme#stdio#prompt_pattern"] = "> "
          end
        },
        {
          "MeanderingProgrammer/render-markdown.nvim",
          dir = "${pkgs.vimPlugins.render-markdown-nvim}",
          ft = { "markdown" },
          cmd = { "RenderMarkdown" },
          ---@module 'render-markdown'
          ---@type render.md.UserConfig
          opts = {
            completions = { lsp = { enabled = true } },
          },
        }
      }
    '';

    extraConfig = /* Lua */ ''
      vim.o.relativenumber = true
      local map = vim.keymap.set

      map("t", "<C-h>", "<C-\\><C-N><C-w>h", { desc = "Terminal window left" })
      map("t", "<C-j>", "<C-\\><C-N><C-w>j", { desc = "Terminal window down" })
      map("t", "<C-k>", "<C-\\><C-N><C-w>k", { desc = "Terminal window up" })
      map("t", "<C-l>", "<C-\\><C-N><C-w>l", { desc = "Terminal window right" })

      require("nvchad.configs.lspconfig").defaults()

      local servers = { "nixd", "lua_ls" }

      -- NvChad v2.5+ / Neovim 0.11+
      if vim.lsp.enable then
        vim.lsp.enable(servers)
      else
        -- Fallback for Neovim 0.10
        local lspconfig = require("lspconfig")
        local nvlsp = require("nvchad.configs.lspconfig")
        for _, lsp in ipairs(servers) do
          lspconfig[lsp].setup({
            on_attach = nvlsp.on_attach,
            on_init = nvlsp.on_init,
            capabilities = nvlsp.capabilities,
          })
        end
      end
    '';
    chadrcConfig = /* lua */ ''
      local M = {}
      M.ui = {
        theme = "catppuccin",
        transparency = true,
      }
      return M
      '';
  };
  xdg.configFile."nvim/after/queries/nix/injections.scm".text = /* scheme */ ''
    ; extends

    ((comment) @_comment
      .
      (indented_string_expression
        (string_fragment) @injection.content)
      (#match? @_comment "^/\\*\\s*[Ll][Uu][Aa]\\s*\\*/$")
      (#set! injection.language "lua")
      (#set! injection.combined))

    (binding
      attrpath: (attrpath
        (identifier) @_path)
      expression: [
        (string_expression
          ((string_fragment) @injection.content
            (#set! injection.language "lua")))
        (indented_string_expression
          ((string_fragment) @injection.content
            (#set! injection.language "lua")))
      ]
      (#match? @_path "(^lua$|Lua$)")
      (#set! injection.combined))

    ((comment) @_comment
      .
      (indented_string_expression
        (string_fragment) @injection.content)
      (#match? @_comment "^/\\*\\s*([Ss]cheme|[Ss]cm)\\s*\\*/$")
      (#set! injection.language "scheme")
      (#set! injection.combined))
  '';
}
