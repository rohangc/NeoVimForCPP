return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    dashboard = { enabled = true },
    indent = { enabled = false },
    input = { enabled = true },
    notifier = { enabled = true },
    picker = {
      enabled = true,
      -- Telescope-style horizontal layout: results left, preview right, prompt at the bottom
      layout = {
        preset = "telescope",
        layout = { width = 0.95, height = 0.95 },
      },
    },
    quickfile = { enabled = true },
    scope = { enabled = true },
    scroll = { enabled = true },
    statuscolumn = { enabled = true },
    terminal = { enabled = true },
    words = { enabled = true },
  },
  keys = {
    -- Pickers (formerly Telescope, same <leader>f* keys)
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Picker [B]uffers", mode = "n" },
    { "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Picker [D]iagnostics", mode = "n" },
    { "<leader>ff", function() Snacks.picker.files() end, desc = "Picker [F]iles", mode = "n" },
    { "<leader>fg", function() Snacks.picker.grep() end, desc = "Picker live [G]rep", mode = "n" },
    { "<leader>fh", function() Snacks.picker.help() end, desc = "Picker [H]elp tags", mode = "n" },
    { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Picker [K]eymaps", mode = "n" },
    { "<leader>ft", function() Snacks.picker.jumps() end, desc = "Picker [T]ag stack (jumplist)", mode = "n" },
    { "<leader>fW", function() Snacks.picker.grep_word() end, desc = "Picker current [W]ord", mode = "n" },
    
    -- Open the GitHub Copilot CLI in a docked bottom split terminal
    { "<leader>ct", function()
        Snacks.terminal.toggle("copilot", {
          win = {
            position = "left", -- Locks it to the bottom
            width = 0.5,        -- Spans 40% of screen width 
          }
        })
      end,
    
      desc = "Toggle [C]odeCompanion [T]erminal (CLI) docked"
    },

    -- Standard Terminal Toggles
    { "<leader>tf", function() Snacks.terminal.toggle(nil, { win = { position = "float" } }) end, desc = "Toggle [F]loating terminal" },
    { "<leader>tl", function() Snacks.terminal.toggle(nil, { win = { position = "left", width=0.5 } }) end, desc = "Toggle docked terminal - [L]eft" },
    { "<leader>ti", function()
        if Snacks.indent.enabled then
          Snacks.indent.disable()
        else
          Snacks.indent.enable()
        end
      end,
      desc = "Toggle [I]ndent hints"
    },
    -- Other Utilities
    { "<leader>bd", function() Snacks.bufdelete() end, desc = "[B]uffer [D]elete" },
  },
}
