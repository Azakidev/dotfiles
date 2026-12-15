-- Here go additional configurations for LSP servers
local capabilities = require("blink.cmp").get_lsp_capabilities()

vim.api.nvim_create_autocmd('LspAttach', {
    desc = 'LSP actions',
    callback = function(event)
        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if client.server_capabilities.inlayHintProvider then
            vim.lsp.inlay_hint.enable(true)
        end

        local telescope_builtin = require('telescope.builtin')

        local opts = { buffer = event.buf, silent = true }
        vim.keymap.set("n", "gd", telescope_builtin.lsp_definitions, opts)
        vim.keymap.set("n", "<F4>", telescope_builtin.lsp_definitions, opts)
    end,
})

vim.filetype.add {
    extension = {
        njk = 'html',
    },
}

vim.lsp.config("emmet_ls", {
    capabilities = capabilities,
    filetypes = {
        "html",
        "njk",
        "html.jinja",
        "jinja",
        "markdown",
        "javascript",
        "javascriptreact"
    }
})

vim.lsp.config("rust_analyzer", {
    capabilities = capabilities,
    settings = {
        ["rust_analyzer"] = {
            checkOnSave = { command = "clippy -- -W clippy::all" },
        }
    }
})

-- OMG Harper leave me alone
vim.lsp.config("harper_ls", {
    settings = {
        ["harper-ls"] = {
            linters = {
                SentenceCapitalization = false,
                LongSentences = false,
                RepeatedWords = false,
                Spaces = false,
                NoFrenchSpaces = false,
                MissingPreposition = false,
                VerbToAdjective = false,
                OhMyGod = false,
                PhrasalVerbAsCompoundNoun = false,
                ToDoHyphen = false
            },
        }
    }
})

vim.lsp.config("jinja_lsp", {
    capabilities = capabilities,
    filetypes = { "nunjucks", "njk", "jinja", "html.jinja" },
    root_markers = { "package.json", ".git" },
    settings = {
        template_extensions = { "njk", "html.jinja", "html" },
        templates = './pages/_includes',
    }
})

vim.lsp.config("blueprint", {
    capabilities = capabilities,
    filetypes = { "blueprint" },
    cmd = { "blueprint-compiler", "lsp" }
})

vim.lsp.config("qmlls", {
    capabilities = capabilities,
    filetypes = { "qml" },
    cmd = { "qmlls6" }
})

vim.lsp.config("omnisharp", {
    capabilities = capabilities,
    settings = {
        ["omnisharp"] = {
            inlay_hints = {
                enable_for_parameters = true,
                for_literal_parameters = true,
                for_indexer_parameters = true,
                for_object_creation_parameters = true,
                for_other_parameters = true,
                enable_for_types = true,
                for_implicit_variable_types = true,
                for_lambda_parameter_types = true,
                for_implicit_object_creation = true,
                suppress_for_parameters_that_differ_only_by_suffix = false,
                suppress_for_parameters_that_match_method_intent = false,
                suppress_for_parameters_that_match_argument_name = false,
            }
        },
    }
})
