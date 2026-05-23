local c = require("colors")

hl.config({
    general = {
        col = {
            active_border   = { colors = { c.base0D, c.base0E }, angle = 45 },
            inactive_border = c.base02,
        },
    },
    decoration = {
        shadow = {
            color = c.base00,
        },
    },
})
