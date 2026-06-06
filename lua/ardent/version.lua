local M = {}

local MIN_VERSION = { 0, 9, 1 }
local cached_result = nil

--- Parse "ardent X.Y.Z" into {major, minor, patch}.
---@param version_string string
---@return integer[]|nil
function M.parse(version_string)
	local major, minor, patch = version_string:match("(%d+)%.(%d+)%.(%d+)")
	if not major then
		return nil
	end
	return { tonumber(major), tonumber(minor), tonumber(patch) }
end

--- Compare two version tables. Returns -1, 0, or 1.
---@param a integer[]
---@param b integer[]
---@return integer
function M.compare(a, b)
	for i = 1, 3 do
		if a[i] < b[i] then
			return -1
		end
		if a[i] > b[i] then
			return 1
		end
	end
	return 0
end

--- Check that ardent is installed and meets minimum version.
--- Result is cached after first call.
---@return boolean
function M.check()
	if cached_result ~= nil then
		return cached_result
	end

	local output = vim.fn.system("ardent --version")

	if vim.v.shell_error ~= 0 then
		vim.notify("[ardent.nvim] Could not run 'ardent'. Is it installed and on your PATH?", vim.log.levels.WARN)
		cached_result = false
		return false
	end

	local version = M.parse(output or "")
	if not version then
		vim.notify("[ardent.nvim] Could not parse ardent version from: " .. vim.trim(output or ""), vim.log.levels.WARN)
		cached_result = false
		return false
	end

	if M.compare(version, MIN_VERSION) < 0 then
		vim.notify(
			string.format(
				"[ardent.nvim] ardent %d.%d.%d found, but >= %d.%d.%d is required. Please update.",
				version[1],
				version[2],
				version[3],
				MIN_VERSION[1],
				MIN_VERSION[2],
				MIN_VERSION[3]
			),
			vim.log.levels.WARN
		)
		cached_result = false
		return false
	end

	cached_result = true
	return true
end

--- Reset the cached version check result.
function M.reset()
	cached_result = nil
end

return M
