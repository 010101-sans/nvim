return {
  "nvim-orgmode/orgmode",
  event = "VeryLazy",
  ft = { "org" },
  config = function()
    -- Force Tree-sitter to use clang (especially important on Windows)
    require("orgmode.utils.treesitter.install").compilers = { "clang" }

    -- Setup Tree-sitter grammar for org files
    -- require("orgmode").setup_ts_grammar()

    -- Setup orgmode itself
    require("orgmode").setup({
      -- Use your actual org file path (Windows-style escaped)
      org_agenda_files = {
        "D:/Coding With VS Code/Sanskar/obsidian/org/**/*",
      },
      org_default_notes_file = "D:/Coding With VS Code/Sanskar/obsidian/org/refile.org",

      -- Optional: you can customize capture templates, agenda views, etc. here
      -- capture_templates = { ... }
    })
  end,
}
