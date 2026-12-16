# Muted theme for 0x96f. Terminal color names only, so it follows ghostty.
# Roles: commands blue, flags yellow, strings green, variables purple,
# literals light cyan, errors red underline; tables mostly plain text.
$env.config.color_config = $env.config.color_config | merge {
    header: default_bold, row_index: dark_gray, separator: dark_gray, empty: dark_gray
    filesize: green, datetime: blue, bool: light_cyan, closure: default, glob: default
    search_result: { bg: dark_gray, fg: default }
    shape_internalcall: blue, shape_external: red, shape_external_resolved: blue, shape_keyword: purple
    shape_flag: yellow, shape_externalarg: default, shape_operator: default, shape_pipe: default, shape_redirection: default
    shape_string: green, shape_string_interpolation: green, shape_raw_string: green, shape_match_pattern: green
    shape_filepath: default, shape_directory: default, shape_globpattern: default, shape_glob_interpolation: default
    shape_variable: purple, shape_vardecl: purple
    shape_int: light_cyan, shape_float: light_cyan, shape_bool: light_cyan, shape_nothing: light_cyan
    shape_datetime: light_cyan, shape_range: light_cyan, shape_binary: light_cyan, shape_literal: light_cyan
    shape_list: default, shape_record: default, shape_table: default, shape_block: default
    shape_closure: default, shape_signature: default, shape_custom: default
    shape_garbage: { fg: red, attr: u }
}

# Commands not found on PATH (typos) show red instead of blue.
$env.config.highlight_resolved_externals = true

# With LS_COLORS unset, nu falls back to a vivid-style palette that colors every
# extension (some with backgrounds). Only mark file types, like eza.
$env.LS_COLORS = "di=34:ln=36:ex=32"

# Menu selections get a dark gray background instead of reverse video, which is
# a glaring bar with 0x96f's bright colors.
$env.config.menus = $env.config.menus | each {|m|
    $m
    | upsert style.text default
    | upsert style.selected_text { bg: dark_gray }
    | upsert style.selected_match_text { bg: dark_gray, attr: u }
}
