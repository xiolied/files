vim.pack.add({
	"https://github.com/vague-theme/vague.nvim",
	"https://github.com/folke/tokyonight.nvim",
})

require("vague").setup({
--	transparent = true,
	bold = true,
	italic = true,
	on_highlights = function(hl, c)
		local function set(groups, opts)
			for _, group in ipairs(groups) do
				hl[group] = opts
			end
		end

		-- Comments: italic
		set({ "Comment", "@comment" }, { fg = c.comment, italic = true })

		-- Keywords: italic
		set({
			"Keyword", "Statement", "Conditional", "Repeat", "Exception",
			"@keyword", "@keyword.function", "@keyword.return",
			"@keyword.conditional", "@keyword.repeat", "@keyword.import",
			"@keyword.exception", "@keyword.operator",
		}, { fg = c.keyword, italic = true })

		-- Function definitions: bold. Calls: normal, so they don't shout
		set({ "Function", "@function", "@function.method" }, { fg = c.func, bold = true })
		set({ "@function.call", "@function.method.call" }, { fg = c.func })
		set({ "@function.builtin" }, { fg = c.func, italic = true })

		-- Types: bold
		set({ "Type", "@type", "@type.definition" }, { fg = c.type, bold = true })
		set({ "@type.builtin" }, { fg = c.builtin, bold = true })

		-- Parameters and self/this: italic
		set({ "@variable.parameter" }, { fg = c.parameter, italic = true })
		set({ "@variable.builtin" }, { fg = c.builtin, italic = true })

		-- Constants: bold. Numbers: normal
		set({ "Boolean", "@boolean" }, { fg = c.number, bold = true })
		set({ "@constant.builtin" }, { fg = c.constant, bold = true })
		set({ "Number", "@number", "@number.float" }, { fg = c.number })

		-- Strings: no italic
		set({ "String", "@string" }, { fg = c.string })
		set({ "@string.escape", "@string.regexp", "@string.special" }, { fg = c.constant })

		-- UI tweaks
		hl.CursorLineNr = { fg = "#ff9e64", bold = true }
		hl.BlinkCmpMenuSelection = { bg = "#404050", bold = true }
        hl.Normal = { fg = c.fg, bg = "none" }
	end,
})

vim.cmd.colorscheme("vague")
-- vim.cmd.colorscheme("tokyonight-night")
-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
-- vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { bg = "#404050", bold = true })
-- vim.api.nvim_set_hl(0, "LineNr", { bg = "#252530", bold = false })
-- vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#ff9e64", bold = true })
