-- For gruvbox and gruvbox-material

require('gruvbox-material').setup({
    italics = true,             -- enable italics in general
    contrast = "hard",        -- set contrast, can be any of "hard", "medium", "soft"
    variant = "material",

    comments = {
        italics = true,           -- enable italic comments
    },
    
    background = {
        transparent = false,      -- set the background to be opaque
    },
    
    float = {
        force_background = false, -- set to true to force backgrounds on floats even when
        background_color = nil,   -- set color for float backgrounds. If nil, uses the default color set
    },
  
    signs = {
        force_background = false, -- set to true to force backgrounds on signs even when
        background_color = nil,   -- set color for sign backgrounds. If nil, uses the default color set
    },
    customize = nil,
})

require("gruvbox").setup({
    variant = "hard",        -- auto, hard, medium, soft, light
    dark_variant = "hard", -- hard, medium, soft
    dim_inactive_windows = false,
    extend_background_behind_borders = false,
  
    enable = {
        terminal = true,
        migrations = true,        -- Handle deprecated options automatically
        devicons = false,          -- Theming devicons with gruvbox
        lualine = false,
    },
  
    styles = {
        bold = true,
        italic = true,
        transparency = false,
    },
  
    groups = {
    -- UI Elements
        border = "gray",
        link = "purple_lite",
        panel = "bg_second",
  
    -- Diagnostic levels
        error = "red_lite",
        hint = "aqua_lite",
        info = "blue_lite",
        ok = "green_lite",
        warn = "yellow_lite",
        note = "yellow_dark",
        todo = "aqua_dark",
  
    -- Git states
        git_add = "green_dark",
        git_change = "yellow_dark",
        git_delete = "red_dark",
        git_dirty = "orange_dark",
        git_ignore = "gray",
        git_merge = "purple_dark",
        git_rename = "blue_dark",
        git_stage = "purple_dark",
        git_text = "yellow_lite",
        git_untracked = "bg2",
  
    -- Headings
        h1 = "red_dark",
        h2 = "yellow_dark",
        h3 = "green_dark",
        h4 = "aqua_dark",
        h5 = "blue_dark",
        h6 = "purple_dark",
    },
  
    palette = {
        -- Override the builtin palette per variant
        -- hard = {
        --     bg_main = "#1D2021",
        --     fg = "#D4C5A0",
        -- },
    },
  
    highlight_groups = {
        -- Comment = { fg = "gray" },
        -- StatusLine = { fg = "bg1", bg = "bg1", blend = 15 },
        -- VertSplit = { fg = "bg4", bg = "bg4" },
        -- Visual = { fg = "bg_second", bg = "fg1", inherit = false },
    },
  
    before_highlight = function(group, highlight, palette)
    end,
})

-- require("gruvbox").setup({
--    terminal_colors = true, -- add neovim terminal colors
--    undercurl = true,
--    underline = true,
--    bold = true,
--    italic = {
--        strings = true,
--        emphasis = true,
--        comments = true,
--        operators = false,
--        folds = true,
--    },
--    strikethrough = false,
--    invert_selection = false,
--    invert_signs = false,
--    invert_tabline = false,
--    inverse = true, -- invert background for search, diffs, statuslines and errors
--    contrast = "hard", -- can be "hard", "soft" or empty string
--    palette_overrides = {},
--    overrides = {},
--    dim_inactive = false,
--    transparent_mode = false,
-- })

vim.cmd([[colorscheme gruvbox]])

-- В neo-tree для gruvbox / gruvbox-material:
-- иконки папок оранжевые, а названия папок рядом с ними — зелёные.
-- В остальных темах цвета остаются такими, как задаёт сама тема.
local function gruvbox_folder_colors()
    local scheme = vim.g.colors_name
    if not scheme then
        return nil
    end

    if scheme == "gruvbox-material" then
        local ok, colors = pcall(require, "gruvbox-material.colors")
        if ok then
            local palette = colors.get(vim.o.background, "medium")
            if palette.orange and palette.green then
                return { icon = palette.orange, name = palette.green }
            end
        end
        -- запасной вариант, если внутренний API темы изменится
        if vim.o.background == "light" then
            return { icon = "#c35e0a", name = "#6c782e" }
        end
        return { icon = "#e78a4e", name = "#a9b665" }
    end

    if scheme:match("^gruvbox") then
        local ok, palette = pcall(require, "gruvbox.palette")
        if ok and palette.orange_lite and palette.green_lite then
            return { icon = palette.orange_lite, name = palette.green_lite }
        end
        if vim.o.background == "light" then
            return { icon = "#AF3A03", name = "#6D680D" }
        end
        return { icon = "#FE8019", name = "#B8BB26" }
    end

    return nil
end

local function apply_folder_colors()
    local colors = gruvbox_folder_colors()
    if not colors then
        return
    end

    vim.api.nvim_set_hl(0, "NeoTreeDirectoryIcon", { fg = colors.icon })
    vim.api.nvim_set_hl(0, "NeoTreeDirectoryName", { fg = colors.name })
    vim.api.nvim_set_hl(0, "NeoTreeRootName", { fg = colors.name, bold = true, italic = true })
    -- иконки файлов без devicon раньше наследовали зелёный из Directory,
    -- оставляем их зелёными, чтобы оранжевыми были только папки
    vim.api.nvim_set_hl(0, "NeoTreeFileIcon", { link = "Directory" })
end

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("GruvboxOrangeFolders", { clear = true }),
    pattern = { "gruvbox", "gruvbox-*", "gruvbox-material" },
    callback = apply_folder_colors,
})

-- Применить сразу к теме, которая загружена при старте.
vim.schedule(apply_folder_colors)
