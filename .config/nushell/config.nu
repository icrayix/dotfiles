# Regenerated every start so it tracks zoxide upgrades; vendor autoload files
# are sourced after config.nu.
let autoload = $nu.data-dir | path join vendor autoload
mkdir $autoload
zoxide init nushell --cmd cd | save -f ($autoload | path join zoxide.nu)

$env.config.show_banner = false
$env.config.edit_mode = "vi"
$env.config.auto_pairs.enable = true
$env.config.cursor_shape.vi_insert = "line"
$env.config.cursor_shape.vi_normal = "block"
$env.config.history.file_format = "sqlite"
$env.config.completions.algorithm = "fuzzy"
$env.config.status_line.enable = false
$env.config.use_kitty_protocol = true
$env.config.keybindings ++= [{
    name: accept_hint, modifier: control, keycode: char_f, mode: [vi_insert vi_normal]
    event: { until: [{ send: historyhintcomplete } { send: menuright } { send: right }] }
}]

# Tab opens the dropdown list instead of the grid.
$env.config.menus ++= [{
    name: completion_menu, only_buffer_difference: false, marker: "| "
    type: { layout: ide, border: false, max_completion_height: 15 }
    style: { match_text: { attr: u } }
}]

# Arguments of external commands come from carapace, which falls back to zsh's
# completion files for commands it has no spec for.
$env.config.completions.external.completer = {|place|
    let spans = $place.command
    with-env { CARAPACE_SHELL: nushell, CARAPACE_BRIDGES: zsh } { carapace $spans.0 nushell ...$spans | from json }
    # carapace reports problems such as an unknown flag as a fake "ERR" entry.
    # null instead of no or bogus entries lets nu fall back to completing paths.
    | if ($in | is-empty) or ($in | any { $in.display? == "ERR" }) { null } else { $in }
}

# Two-line prompt modeled on the old p10k lean setup. The blank line above it
# comes from a pre_prompt hook: reedline draws the right prompt on the prompt's
# first line, so a leading newline here would put the duration on an empty line.
$env.config.hooks.pre_prompt ++= [{|| print "" }]
let prompt_char = {|c| if $env.LAST_EXIT_CODE == 0 { $"(ansi magenta)($c) " } else { $"(ansi red)($c) " } }
$env.config.prompt = {
    left: {||
        let dir = try {
            ["~" ($env.PWD | path relative-to $nu.home-dir)] | compact --empty | path join
        } catch { $env.PWD }
        $"(ansi blue)($dir)(ansi reset)\n"
    }
    right: {||
        let code = $env.LAST_EXIT_CODE
        # Negative (nu) or above 128 (shells) means the command was killed by a signal.
        let signal = if $code < 0 or $code > 128 {
            ^kill -l ($code | math abs) | complete | if $in.exit_code == 0 { $"SIG($in.stdout | str trim)" }
        }
        let status = if $code != 0 { $"(ansi red)($signal | default $code)" }
        let s = ($env.CMD_DURATION_MS? | default 0 | into int) // 1000
        let duration = if $s >= 5 {
            let parts = [[($s // 3600) h] [($s mod 3600 // 60) m] [($s mod 60) s]] | where { $in.0 > 0 } | each { $"($in.0)($in.1)" }
            $"(ansi yellow)($parts | str join ' ')"
        }
        [$status $duration] | compact | str join " " | $"($in)(ansi reset)"
    }
    vi_insert: {|| do $prompt_char "❯" }
    vi_normal: {|| do $prompt_char "❮" }
    vi_visual: {|| do $prompt_char "◆" }
    transient: { left: "" }
}

$env.config.hooks.pre_prompt ++= [{|| direnv export json | from json | default {} | load-env }]

# Closest nu equivalent of the old eza alias: hidden files, directories first.
def l [path: glob = "."] {
    ls --all --long $path
    | sort-by --ignore-case --natural {|e| $e.type != dir } name
    | each {|e| {
        name: (if $e.type == symlink { $"(ansi cyan)($e.name)(ansi reset) -> ($e.target)" } else { $e.name })
        size: (if $e.type == dir { "-" } else { $e.size })
        modified: ($e.modified | format date "%e %b %H:%M")
    } }
    | table --theme none --index false
}

# Abbreviations expand as you type, so history and completion see the real command.
$env.config.abbreviations = { cat: bat, lg: lazygit, m: make, br: "bun run", c: clear, docker: podman }
