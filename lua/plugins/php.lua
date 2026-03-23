-- Add this at the very top of the file, outside the return
vim.filetype.add({
    pattern = {
        [".*%.blade%.php"] = "blade",
    },
})

return {
    {
        "stevearc/conform.nvim",
        optional = true,
        opts = function(_, opts)
        opts.formatters_by_ft = opts.formatters_by_ft or {}

        -- New syntax: list the formatters and set stop_after_first
        opts.formatters_by_ft.php = { "pint", "php_cs_fixer", stop_after_first = true }
        opts.formatters_by_ft.blade = { "pint", "php_cs_fixer", stop_after_first = true }
        end,
    },
}
