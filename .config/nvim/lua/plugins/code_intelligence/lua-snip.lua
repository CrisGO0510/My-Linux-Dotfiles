return {
	{
		"L3MON4D3/LuaSnip",
		version = "v2.*",
		build = "make install_jsregexp",
		event = "InsertEnter",
		dependencies = { "rafamadriz/friendly-snippets" },
		config = function()
			local ls = require("luasnip")
			-- Al salir de insert LuaSnip resincroniza las copias de un placeholder
			-- (el `array[index]` del snippet `for`) y pisa lo que se editó en ellas.
			-- Si el cursor no está en el placeholder activo, se suelta el snippet antes.
			-- Debe crearse antes de ls.setup() para correr antes que su autocmd.
			vim.api.nvim_create_autocmd("InsertLeave", {
				callback = function()
					local node = ls.session.current_nodes[vim.api.nvim_get_current_buf()]
					if not node then
						return
					end
					local from, to = node:get_buf_position()
					local row, col = unpack(vim.api.nvim_win_get_cursor(0))
					row = row - 1
					local despues_de_from = row > from[1] or (row == from[1] and col >= from[2])
					local antes_de_to = row < to[1] or (row == to[1] and col <= to[2])
					if not (despues_de_from and antes_de_to) then
						ls.unlink_current()
					end
				end,
			})
			ls.setup({})
			require("luasnip.loaders.from_vscode").lazy_load()
		end,
	},
}
