local function get_oil_current_file()
  local current_file = require("oil").get_cursor_entry().parsed_name
  local current_path = require("oil").get_current_dir()
  return '"' .. current_path .. current_file .. '"'
end

local function run_on_path_callback()
  vim.api.nvim_feedkeys(": " .. get_oil_current_file() .. "!", "", true)
end

local function get_current_dir_escaped()
  local cdir = require("oil").get_current_dir()
  return string.gsub(cdir, " ", "\\ ")
end

vim.keymap.set("n", "!", run_on_path_callback, { desc = "Start cmd line prompt with file under cursor", buf = 0 })

vim.keymap.set("n", "è", ':FzfLua files cwd=' .. get_current_dir_escaped() .. '<cr>', { desc = "Find file starting from the current dir", buf = 0 })

vim.keymap.set("n", "<leader>gw", ":vimgrep // " .. get_current_dir_escaped() .. "**/*<c-b><c-right><right><right>",
{ desc = "vimgrep starting from the current dir", buf = 0 })
