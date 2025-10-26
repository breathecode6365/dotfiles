-- lua/dap/java.lua
-- This file configures the Java Debug Adapter for nvim-dap,
-- prioritizing automatic setup via mason-nvim-dap.

local dap_ok, dap = pcall(require, "dap")
if not dap_ok then return end

-- Check if mason-nvim-dap is available.
local mason_dap_ok, mason_dap = pcall(require, "mason-nvim-dap")

if mason_dap_ok then
  -- Mason will automatically install and configure the correct debug adapter for Java.
  -- CRITICAL CHANGE: Using 'java-debug-adapter' instead of 'java-debug-server'
  mason_dap.setup({
    -- Ensure the correct name is listed here to be installed/configured
    ensure_installed = { "java-debug-adapter" },
    automatic_setup = true, -- Automatically set up the adapter configuration
  })

else
  -- Fallback: Manual configuration if mason-nvim-dap isn't used or loaded.
  -- This setup manually configures the VS Code Java Debugger adapter.
  -- CRITICAL CHANGE: The path must also reference the correct folder name.
  local extension_path = vim.fn.stdpath("data") .. "/mason/packages/java-debug-adapter/extension"
  local bundles = vim.split(
    vim.fn.glob(extension_path .. "/server/plugins/*", true),
    "\n"
  )
  table.insert(bundles, extension_path .. "/server/com.microsoft.java.debug.core/build/libs/com.microsoft.java.debug.core.jar")

  dap.adapters.java = {
    type = "server",
    port = 5005,
    host = "127.0.0.1",
    options = {
      allow_output_capture = true,
    },
    executable = {
      command = "java",
      args = {
        "-Declipse.debug.testMode=true",
        "-Dosgi.requiredJavaVersion=1.8",
        "-Dosgi.instance.area.default=@user.home/Library/Caches/vscode-languageclient/workspace",
        "-Dfile.encoding=UTF-8",
        "-Dlog.protocol=true",
        "-Dlsp.extlog.level=ALL",
        "-Xverify:none",
        "-Xdebug",
        "-Xrunjdwp:transport=dt_socket,server=y,suspend=n,address=127.0.0.1:5005",
        "-jar",
        vim.fn.glob(extension_path .. "/server/com.microsoft.java.debug.plugin/target/com.microsoft.java.debug.plugin-*.jar"),
      },
    },
  }
end


-- The dap.configurations part remains similar, but simplified for clean launch.
-- Mason does not automatically set configurations, so we define them here.
dap.configurations.java = {
  {
    type = "java",
    request = "launch",
    name = "Launch Current File (Single)",
    mainClass = function()
      -- Prompts for the main class name
      return vim.fn.input("Main class > ", vim.fn.expand("%:t:r"), "file")
    end,
    -- Add the classpath to ensure all dependencies are found
    classpath = {
      vim.fn.getcwd() .. "/bin", -- standard path for compiled classes
      -- Add any other directories containing dependencies here
    },
    cwd = vim.fn.getcwd(),
    console = "integratedTerminal",
  },
  {
    type = "java",
    request = "attach",
    name = "Attach to Remote",
    hostName = "127.0.0.1",
    port = vim.fn.input("Remote Port: ", 5005),
  }
}

