---@type conform.FileFormatterConfig
return {
	meta = {
		url = "https://github.com/idleberg/ardent",
		description = "Opinionated formatter for NSIS scripts.",
	},
	command = "ardent",
	args = function(self, ctx)
		local args = { "format" }
		local opts = self.options or {}

		if opts.eol then
			table.insert(args, "--eol")
			table.insert(args, opts.eol)
		end
		if opts.indent_size then
			table.insert(args, "--indent-size")
			table.insert(args, tostring(opts.indent_size))
		end
		if opts.use_spaces then
			table.insert(args, "--use-spaces")
		end
		if opts.single_quote then
			table.insert(args, "--single-quote")
		end
		if opts.no_trim then
			table.insert(args, "--no-trim")
		end
		if opts.print_width then
			table.insert(args, "--print-width")
			table.insert(args, tostring(opts.print_width))
		end

		return args
	end,
	stdin = true,
	condition = function(self, ctx)
		return require("ardent.version").check()
	end,
}
