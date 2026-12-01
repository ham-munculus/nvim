require("fff").setup({
	layout = {
		preview_position = "right",
	},
	git = {
		status_text_color = true,
	},
})
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "fff.nvim" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("fff.nvim")
			end
			local download = require("fff.download")
			if vim.fn.hostname() == "rpiserver" then
				download.download_binary()
			else
				download.download_or_build_binary()
			end
		end
	end,
})

vim.g.fff = {
	lazy_sync = true,
	debug = { enabled = true, show_scores = true },
}

vim.keymap.set("n", "<leader>ff", function()
	require("fff").find_files()
end, { desc = "FFFind files" })

vim.keymap.set("n", "<leader>fg", function()
	require("fff").live_grep() -- live content grep
end, { desc = "FFFind grep codebase" })
