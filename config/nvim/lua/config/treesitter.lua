-- nvim-treesitter `main` branch. The old `nvim-treesitter.configs` module is gone:
-- parsers are installed explicitly, and highlighting/indent are switched on per
-- buffer with Neovim's built-in vim.treesitter API.
local ok, ts = pcall(require, "nvim-treesitter")
if not ok then
  return
end

-- Parsers to always have. install() skips ones that are already installed.
ts.install { "python", "cpp", "lua", "vim", "json", "toml", "bash", "markdown", "markdown_inline" }

local available = {}
for _, lang in ipairs(ts.get_available()) do
  available[lang] = true
end

local function start(buf, lang)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  if pcall(vim.treesitter.start, buf, lang) then
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

-- Highlight + indent every buffer that has a parser. If the parser is missing but
-- available, install it in the background first (replaces the old `auto_install`).
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if not lang then
      return
    end
    if vim.treesitter.language.add(lang) then
      start(ev.buf, lang)
    elseif available[lang] then
      ts.install(lang):await(function()
        vim.schedule(function()
          start(ev.buf, lang)
        end)
      end)
    end
  end,
})

-- Text objects (nvim-treesitter-textobjects, `main` branch)
local tok, textobjects = pcall(require, "nvim-treesitter-textobjects")
if not tok then
  return
end

textobjects.setup {
  select = {
    -- Automatically jump forward to textobj, similar to targets.vim
    lookahead = true,
    selection_modes = {
      ["@function.inner"] = "V", -- linewise
      ["@function.outer"] = "V", -- linewise
      ["@class.outer"] = "V", -- linewise
      ["@class.inner"] = "V", -- linewise
      ["@parameter.outer"] = "v", -- charwise
    },
    include_surrounding_whitespace = false,
  },
}

local select = require("nvim-treesitter-textobjects.select")
for keys, spec in pairs {
  af = { "@function.outer", "Select around function" },
  ["if"] = { "@function.inner", "Select inner function" },
  ac = { "@class.outer", "Select around class" },
  ic = { "@class.inner", "Select inner part of a class region" },
} do
  vim.keymap.set({ "x", "o" }, keys, function()
    select.select_textobject(spec[1], "textobjects")
  end, { desc = spec[2] })
end
