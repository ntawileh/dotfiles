local vault_path = vim.fn.expand("~") .. "/Documents/notes"
local inbox_dir = "0-Inbox"
--
return {
    --"epwalsh/obsidian.nvim",
    "obsidian-nvim/obsidian.nvim",
    version = "*", -- recommended, use latest release instead of latest commit
    ft = "markdown",
    -- dependencies = {
    --     -- Required.
    --     "nvim-lua/plenary.nvim",
    --     -- "hrsh7th/nvim-cmp",
    --     -- "nvim-telescope/telescope.nvim",
    --     -- "ibhagwan/fzf-lua",
    --     -- "nvim-treesitter/nvim-treesitter",
    -- },

    keys = {
        { "<leader>o", "", desc = "Obsidian" },
        { "<leader>od", ":Obsidian today<cr>", desc = "obsidian [d]aily" },
        { "<leader>oT", ":Obsidian today 1<cr>", desc = "obsidian [T]omorrow" },
        { "<leader>oy", ":Obsidian yesterday<cr>", desc = "obsidian [y]esterday" },
        { "<leader>ob", ":Obsidian backlinks<cr>", desc = "obsidian [b]acklinks" },
        { "<leader>ol", ":Obsidian link<cr>", desc = "obsidian [l]ink selection" },
        { "<leader>of", ":Obsidian follow_link<cr>", desc = "obsidian [f]ollow link" },
        { "<leader>on", ":Obsidian new<cr>", desc = "obsidian [n]ew" },
        { "<leader>os", ":Obsidian search<cr>", desc = "obsidian [s]earch" },
        { "<leader>oO", ":Obsidian quick_switch<cr>", desc = "obsidian [O]pen quickswitch" },
        { "<leader>oo", ":Obsidian open<cr>", desc = "obsidian [o]pen in app" },
        { "<leader>oP", ":Obsidian paste_img <cr>", desc = "obsidian [P]aste image" },
        {
            "<leader>ot",
            function()
                require("ntawileh.obsidian").show_tasks()
            end,
            desc = "obsidian [t]asks",
        },
    },

    cmd = {
        "Obsidian",
    },

    ---@module 'obsidian'
    ---@type obsidian.config
    opts = {
        legacy_commands = false,
        -- dir = vault_path, -- no need to call 'vim.fn.expand' here
        workspaces = {
            {
                name = "nadim",
                path = vault_path,
            },
            {
                name = "dev",
                path = "~/Documents/notes-dev",
            },
        },
        -- completion = {
        --     nvim_cmp = false,
        --     blink = true,
        -- },

        daily_notes = {
            folder = "5-Daily",
            template = "t_daily",
            -- Optional, if you want to change the date format for the ID of daily notes.
            -- date_format = "%Y-%m-%d",
            -- Optional, if you want to change the date format of the default alias of daily notes.
            -- alias_format = "%B %-d, %Y",
        },

        frontmatter = {
            enabled = true,
        },

        -- Optional, for templates (see below).
        templates = {
            subdir = "meta/templates",
            folder = "meta/templates",
            date_format = "%Y-%m-%d-%a",
            time_format = "%H:%M",
        },

        open = {
            func = function(uri)
                vim.ui.open(uri, { cmd = { "open", "-a", "/Applications/Obsidian.app" } })
            end,
        },

        ui = {
            enable = false, -- set to false to disable all additional syntax features
            -- update_debounce = 200, -- update delay after a text change (in milliseconds)
            -- -- Define how various check-boxes are displayed
            -- checkboxes = {
            --     -- NOTE: the 'char' value has to be a single character, and the highlight groups are defined below.
            --     [" "] = { char = "󰄱", hl_group = "ObsidianTodo" },
            --     ["x"] = { char = "", hl_group = "ObsidianDone" },
            --     [">"] = { char = "", hl_group = "ObsidianRightArrow" },
            --     ["~"] = { char = "󰰱", hl_group = "ObsidianTilde" },
            --     -- Replace the above with this if you don't have a patched font:
            --     -- [" "] = { char = "☐", hl_group = "ObsidianTodo" },
            --     -- ["x"] = { char = "✔", hl_group = "ObsidianDone" },
            --
            --     -- You can also add more custom ones...
            -- },
            -- external_link_icon = { char = "", hl_group = "ObsidianExtLinkIcon" },
            -- -- Replace the above with this if you don't have a patched font:
            -- -- external_link_icon = { char = "", hl_group = "ObsidianExtLinkIcon" },
            -- reference_text = { hl_group = "ObsidianRefText" },
            -- highlight_text = { hl_group = "ObsidianHighlightText" },
            -- tags = { hl_group = "ObsidianTag" },
            -- hl_groups = {
            --     -- The options are passed directly to `vim.api.nvim_set_hl()`. See `:help nvim_set_hl`.
            --     ObsidianTodo = { bold = true, fg = "#f78c6c" },
            --     ObsidianDone = { bold = true, fg = "#89ddff" },
            --     ObsidianRightArrow = { bold = true, fg = "#f78c6c" },
            --     ObsidianTilde = { bold = true, fg = "#ff5370" },
            --     ObsidianRefText = { underline = true, fg = "#c792ea" },
            --     ObsidianExtLinkIcon = { fg = "#c792ea" },
            --     ObsidianTag = { italic = true, fg = "#89ddff" },
            --     ObsidianHighlightText = { bg = "#75662e" },
            -- },
        },

        attachments = {
            folder = "meta/attachments",
            confirm_image_paste = true,
        },

        new_notes_location = "notes_subdir",

        -- -- Optional, customize how note IDs are generated given an optional title.
        -- ---@param title string|?
        -- ---@return string
        -- note_id_func = function(title)
        --     -- Create note IDs in a Zettelkasten format with a timestamp and a suffix.
        --     -- In this case a note with the title 'My new note' will be given an ID that looks
        --     -- like '1657296016-my-new-note', and therefore the file name '1657296016-my-new-note.md'
        --     local suffix = ""
        --     if title ~= nil then
        --         -- If title is given, transform it into valid file name.
        --         suffix = title:gsub(" ", "-"):gsub("[^A-Za-z0-9-]", ""):lower()
        --     else
        --         -- If title is nil, just add 4 random uppercase letters to the suffix.
        --         for _ = 1, 4 do
        --             suffix = suffix .. string.char(math.random(65, 90))
        --         end
        --     end
        --     return tostring(os.time()) .. "-" .. suffix
        -- end,

        -- Optional, customize how note file names are generated given the ID, target directory, and title.
        ---@param spec { id: string, dir: obsidian.Path, title: string|? }
        ---@return string|obsidian.Path The full path to the new note.
        note_path_func = function(spec)
            local dir_str = tostring(spec.dir)
            if dir_str:match("Daily/?$") then -- does NOT end with 'Daily' or 'Daily/'
                local path = spec.dir / tostring(spec.id)
                return path:with_suffix(".md")
            else
                -- Handle or return nil or spec.dir as needed
                local path = spec.dir / inbox_dir / tostring(spec.id)
                return path:with_suffix(".md")
            end
        end,

        picker = {
            name = "snacks.picker",
        },
    },

    mappings = {
        --   ["gf"] = require("obsidian.mapping").gf_passthrough(),
        --   -- Overrides the 'gf' mapping to work on markdown/wiki links within your vault.
        ["gf"] = {
            action = function()
                return require("obsidian").util.gf_passthrough()
            end,
            opts = { noremap = false, expr = true, buffer = true },
        },
        -- Toggle check-boxes.
        ["<leader>ch"] = {
            action = function()
                return require("obsidian").util.toggle_checkbox()
            end,
            opts = { buffer = true },
        },
        -- Smart action depending on context, either follow link or toggle checkbox.
        ["<cr>"] = {
            action = function()
                return require("obsidian").util.smart_action()
            end,
            opts = { buffer = true, expr = true },
        },
    },

    config = function(_, opts)
        require("obsidian").setup(opts)
        vim.opt.conceallevel = 1
        vim.keymap.set("n", "gd", function()
            if require("obsidian").util.cursor_on_markdown_link() then
                return "<cmd>ObsidianFollowLink<CR>"
            else
                return "gd"
            end
        end, { noremap = false, expr = true })
    end,
}
