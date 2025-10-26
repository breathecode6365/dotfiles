return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter.configs").setup({
        -- Languages to install
        ensure_installed = {
          "lua", "python", "javascript", "typescript", "html", "css",
          "json", "java", "bash", "markdown", "c", "cpp"
        },

        sync_install = false, -- install languages asynchronously
        auto_install = true,  -- auto install missing parsers
        highlight = {
          enable = true,       -- enable syntax highlighting
          additional_vim_regex_highlighting = false,
        },
        indent = {
          enable = true        -- enable smart indentation
        },
      })
    end
  }
}
