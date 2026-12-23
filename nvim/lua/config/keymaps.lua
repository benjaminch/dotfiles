-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Prefer workspace-wide symbol search. If the LSP cannot provide that,
-- fall back to project tags instead of limiting the search to the current file.
local function search_symbols()
  local clients = vim.lsp.get_active_clients({ bufnr = 0 })

  -- Check if any active client supports workspace symbols
  local has_workspace_symbol = false
  for _, client in ipairs(clients) do
    if client.server_capabilities.workspaceSymbolProvider then
      has_workspace_symbol = true
      break
    end
  end

  -- Tags are broader than document symbols and work across mixed file types.
  if not has_workspace_symbol then
    require("fzf-lua").tags()
  else
    require("fzf-lua").lsp_live_workspace_symbols()
  end
end

vim.keymap.set("n", "<leader>sS", search_symbols, { desc = "Workspace Symbols (with fallback)" })

vim.keymap.set("n", "<leader>tH", function()
  local root = vim.fs.root(0, "go.mod")
  local manifest = "tests/consumer/Cargo.toml"
  if not root or vim.fn.filereadable(root .. "/" .. manifest) == 0 then
    vim.notify("Open a file in helm-rs first", vim.log.levels.WARN)
    return
  end

  local helm = vim.env.HELM_BIN
  local local_helm = root .. "/target/helm-v4.3.0"
  if not helm and vim.fn.executable(local_helm) == 1 then
    helm = local_helm
  end

  Snacks.terminal.open({
    "cargo", "test", "--locked", "--all-features",
    "--manifest-path", manifest, "--target-dir", "target",
  }, { cwd = root, env = helm and { HELM_BIN = helm } or nil, interactive = false })
end, { desc = "Test both Helm backends" })
