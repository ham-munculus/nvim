require("fff").setup({
	layout = {
		preview_position = "right",
	},
	git = {
		status_text_color = true,
	},
})
local on_server = vim.fn.hostname() == "rpiserver"
local download = require("fff.download")
-- vim.pack.add has already fired the install event on a fresh checkout.
if on_server and vim.fn.filereadable(download.get_binary_path()) == 0 then
	download.download_binary()
end

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "fff.nvim" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("fff.nvim")
			end
			if on_server then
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
