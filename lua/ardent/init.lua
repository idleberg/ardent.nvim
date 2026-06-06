local M = {}

---@class ardent.Config
---@field eol? string "crlf" | "lf"
---@field indent_size? integer
---@field use_spaces? boolean
---@field single_quote? boolean
---@field no_trim? boolean
---@field print_width? integer

---@type ardent.Config
M.config = {}

---@param opts? ardent.Config
function M.setup(opts)
	M.config = vim.tbl_deep_extend("force", {}, opts or {})
end

return M
