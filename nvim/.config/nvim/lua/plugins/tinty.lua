return {
  "tinted-theming/tinted-nvim",
  priority = 10000, -- load colorscheme early
  lazy = false,    -- apply on startup
  opts = {
    default_scheme = "base16-ayu-dark", -- pick any bundled Base16/Base24
    -- compile = true, -- optional: precompile for faster startup
	selector = {
        enabled = true,
        mode = "cmd",
        watch = true,
        path = "~/.local/share/tinted-theming/tinty/current_scheme",
        env = "TINTED_THEME",
        cmd = "tinty current",
    },
  },
}
