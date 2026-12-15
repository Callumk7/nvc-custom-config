local session_prefix = (assert(vim.uv.random(16)):gsub(".", function(byte)
	return string.format("%02x", byte:byte())
end))

return {
	{
		"milanglacier/minuet-ai.nvim",
		main = "minuet",
		lazy = false, -- Register the virtual text FileType hook before opening the first buffer.
		opts = {
			provider = "claude", -- OpenCode Go serves Qwen through the Anthropic Messages API.
			request_timeout = 5,
			n_completions = 1,
			throttle = 1500,
			debounce = 600,
			virtualtext = {
				auto_trigger_ft = { "*" },
				auto_trigger_ignore_ft = { "gitcommit", "gitrebase", "TelescopePrompt" },
				show_on_completion_menu = true,
				keymap = { accept = "<C-CR>" },
			},
			enable_predicates = {
				function()
					local name = vim.fn.expand "%:t"
					return vim.bo.buftype == "" and name ~= ".env" and not name:match "^%.env%."
				end,
			},
			provider_options = {
				claude = {
					api_key = "OPENCODE_GO_API_KEY",
					end_point = "https://opencode.ai/inference/go/anthropic/v1/messages",
					model = "qwen3.8-flash",
					max_tokens = 128,
					transform = {
						function(request)
							-- Reuse the routing ID for completions in the same buffer.
							request.headers["x-opencode-session"] = session_prefix .. "-" .. vim.api.nvim_get_current_buf()
							request.headers["User-Agent"] = "minuet-ai.nvim"
							return request
						end,
					},
					optional = {
						top_p = 0.9,
						thinking = { type = "disabled" },
					},
				},
			},
		},
	},
}
