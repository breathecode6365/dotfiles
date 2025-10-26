vim.lsp.config("jdtls", {
  cmd = { "/Users/punithdandluri/.local/share/nvim/mason/bin/jdtls" },
  filetypes = { "java" },
  root_markers = { "pom.xml", "build.gradle", ".git" },
  root_dir = function(fname)
    local util = require("lspconfig.util")
    return util.root_pattern("pom.xml", "build.gradle", ".git")(fname)
           or vim.fn.getcwd()  -- fallback for CP templates
  end,
  settings = {
    java = {
      configuration = {
        runtimes = {
          {
            name = "JavaSE-21",
            path = "/Library/Java/JavaVirtualMachines/jdk-21.jdk/Contents/Home",
          },
        },
      },
    },
  },
})

vim.lsp.enable("jdtls")
