---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "everblush",
  transparency = true,

  hl_override = {
    -- Purple/lavender accents for UI
    FloatBorder = { fg = "#c2c2f4" },
    WinSeparator = { fg = "#3b3857" },
    LineNr = { fg = "#6e6b8f" },
    CursorLine = { bg = "#1c1a2e" },
    CursorLineNr = { fg = "#c2c2f4", bold = true },
    Visual = { bg = "#323059" },
    TelescopeBorder = { fg = "#c2c2f4" },
    TelescopePromptBorder = { fg = "#c2c2f4" },
    TelescopeResultsBorder = { fg = "#3b3857" },
    TelescopePreviewBorder = { fg = "#3b3857" },
    PmenuSel = { bg = "#323059", fg = "#f2f2fd", bold = true },
    MatchParen = { fg = "#c2c2f4", bg = "#323059", bold = true },

    -- NvimTree (purple/lavender folder icons & text)
    Directory = { fg = "#c2c2f4" },
    NvimTreeFolderIcon = { fg = "#c2c2f4" },
    NvimTreeFolderName = { fg = "#c2c2f4" },
    NvimTreeOpenedFolderName = { fg = "#dcdcf9", bold = true },
    NvimTreeEmptyFolderName = { fg = "#9d9cd6" },
    NvimTreeSymlinkFolderName = { fg = "#dcdcf9" },
    NvimTreeIndentMarker = { fg = "#3b3857" },
    NvimTreeFolderArrowClosed = { fg = "#6e6b8f" },
    NvimTreeFolderArrowOpen = { fg = "#c2c2f4" },
    NvimTreeCursorLine = { bg = "#1c1a2e" },
    NvimTreeWinSeparator = { fg = "#3b3857" },

    -- Tokyo Night style syntax colors (unchanged)
    Comment = { fg = "#565f89", italic = true },
    ["@comment"] = { fg = "#565f89", italic = true },

    Keyword = { fg = "#bb9af7" },
    ["@keyword"] = { fg = "#bb9af7" },
    ["@keyword.function"] = { fg = "#bb9af7" },
    ["@keyword.return"] = { fg = "#bb9af7" },
    ["@keyword.modifier"] = { fg = "#bb9af7" },
    Conditional = { fg = "#bb9af7" },
    Repeat = { fg = "#bb9af7" },

    Function = { fg = "#7aa2f7" },
    ["@function"] = { fg = "#7aa2f7" },
    ["@function.call"] = { fg = "#7aa2f7" },
    ["@function.method"] = { fg = "#7aa2f7" },
    ["@function.method.call"] = { fg = "#7aa2f7" },

    String = { fg = "#9ece6a" },
    ["@string"] = { fg = "#9ece6a" },

    Number = { fg = "#ff9e64" },
    ["@number"] = { fg = "#ff9e64" },
    Boolean = { fg = "#ff9e64" },
    ["@boolean"] = { fg = "#ff9e64" },
    Constant = { fg = "#ff9e64" },
    ["@constant"] = { fg = "#ff9e64" },

    Type = { fg = "#2ac3de" },
    ["@type"] = { fg = "#2ac3de" },
    ["@type.builtin"] = { fg = "#2ac3de" },

    Identifier = { fg = "#c0caf5" },
    ["@variable"] = { fg = "#c0caf5" },
    ["@variable.parameter"] = { fg = "#e0af68" },
    ["@property"] = { fg = "#73daca" },
    ["@variable.member"] = { fg = "#73daca" },

    Operator = { fg = "#89ddff" },
    ["@operator"] = { fg = "#89ddff" },
    Delimiter = { fg = "#a9b1d6" },
    ["@punctuation.bracket"] = { fg = "#a9b1d6" },
    ["@punctuation.delimiter"] = { fg = "#a9b1d6" },
  },
}

return M