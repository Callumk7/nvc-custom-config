--type conform.options
local options = {
	formatters = {
		-- Mason makes oxfmt available globally; only use it in projects that opt in.
		oxfmt = { require_cwd = true },
		biome = {
			require_cwd = true,
		},
		deno_fmt = {
			cwd = require("conform.util").root_file { "deno.json" },
			require_cwd = true,
		},
	},
	timeout_ms = 150000,
	lsp_fallback = true,

	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "oxfmt", "biome", "prettier", stop_after_first = true },
		typescript = { "oxfmt", "biome", "deno_fmt", "prettier", stop_after_first = true },
		javascriptreact = { "oxfmt", "biome", "prettier", stop_after_first = true },
		typescriptreact = { "oxfmt", "biome", "prettier", stop_after_first = true },
		vue = { "oxfmt", "prettier", stop_after_first = true },
		css = { "oxfmt", "biome", "prettier", stop_after_first = true },
		html = { "oxfmt", "biome", "prettier", stop_after_first = true },
		markdown = { "oxfmt", "prettier", stop_after_first = true },
		json = { "oxfmt", "biome", "prettier", stop_after_first = true },
		rust = { "rustfmt" },
		go = { "gofmt" },
		sh = { "shfmt" },
		astro = { "prettier" },
		ruby = { "rubyfmt" },
		gleam = { "gleam" },
	},

	-- adding same formatter for multiple filetypes can look too much work for some
	-- instead of the above code you could just use a loop! the config is just a table after all!

	format_on_save = {
		-- These options will be passed to conform.format()
		timeout_ms = 150000,
		lsp_fallback = true,
	},
}

return options
