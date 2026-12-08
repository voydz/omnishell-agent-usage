-- Hosts and options for this bar widget. OmniWM 0.9 reads this file and
-- ignores settings.toml, so a missing capabilities.network makes every
-- request fail with network_denied and no permission prompt.
return {
    capabilities = {
        network = { "127.0.0.1" },
        purpose = "Reads AI usage from a local CodexBar server.",
    },
    options = {
        providers = {
            type = "strings",
            title = "Providers (CodexBar IDs)",
            default = { "codex", "cursor", "copilot" },
        },
        percent = {
            type = "boolean",
            title = "Show percentage on the bar",
            default = true,
        },
        refresh = {
            type = "number",
            title = "Refresh interval (seconds)",
            default = 120,
            min = 60,
            max = 3600,
            step = 30,
        },
        port = {
            type = "number",
            title = "CodexBar server port",
            default = 18487,
            min = 1024,
            max = 65535,
            step = 1,
        },
    },
}
