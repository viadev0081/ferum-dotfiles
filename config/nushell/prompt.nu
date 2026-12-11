def create_left_prompt [] {
    let dir = try {
        let rel = ($env.PWD | path relative-to $nu.home-dir)
        if ($rel == '') { '~' } else { ([~ $rel] | path join) }
    } catch {
        $env.PWD
    }

    let path_color = (ansi green_bold)
    let path_segment = $"($path_color)($dir)(ansi reset)"

    # Безопасная проверка ветки Git
    let git_info = (do { git branch --show-current } | complete)
    let git_segment = if ($git_info.exit_code == 0 and ($git_info.stdout | str trim) != "") {
        $" (ansi yellow)[ ($git_info.stdout | str trim)](ansi reset)"
    } else {
        ""
    }

    $"($path_segment)($git_segment) (ansi cyan_bold)❯(ansi reset) "
}

def create_right_prompt [] {
    let time_segment = ([
        (ansi reset)
        (ansi magenta)
        (date now | format date '%H:%M:%S')
    ] | str join)

    $time_segment
}

# Применяем функции к промпту
$env.PROMPT_COMMAND = {|| create_left_prompt }
$env.PROMPT_COMMAND_RIGHT = {|| create_right_prompt }

# Настройка индикаторов режимов (обычный / vi-режим)
$env.PROMPT_INDICATOR = {|| "" }
$env.PROMPT_INDICATOR_VI_INSERT = {|| ": " }
$env.PROMPT_INDICATOR_VI_NORMAL = {|| "〉" }
$env.PROMPT_MULTILINE_INDICATOR = {|| "::: " }
