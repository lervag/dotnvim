local parts = require "lervag.statusline.parts"
local ctx = require "lervag.statusline.context"
local ui = require "lervag.statusline.ui"

local tex_icons = {
  [-1] = "tex_off",
  [0] = "tex_off",
  [1] = "tex_compiling",
  [2] = "tex_ok",
  [3] = "tex_failed",
}

local filetypes = {}

---@return string
function filetypes.tex()
  local status =
    vim.tbl_get(vim.b[ctx.active_bufnr], "vimtex", "compiler", "status")
  local icon = tex_icons[status]

  return table.concat {
    icon and ui.icon(icon) or "",
    parts.filename(),
    parts.common(),
    "%=",
    parts.git(),
    " ",
  }
end

function filetypes.wiki()
  local name = vim.fn.fnamemodify(ctx.active_name, ":t:r")
  local in_journal = vim.tbl_get(vim.b[ctx.active_bufnr], "wiki", "in_journal")

  return table.concat {
    ui.icon(in_journal == 1 and "journal" or "wiki"),
    ui.colorize_active(name, "gold"),
    parts.wiki_broken_links(),
    parts.common(),
  }
end

local M = {}

---@return string | nil
function M.parse()
  local ok, ft =
    pcall(vim.api.nvim_get_option_value, "filetype", { buf = ctx.active_bufnr })
  if ok and filetypes[ft] then
    return filetypes[ft]()
  end
end

return M
