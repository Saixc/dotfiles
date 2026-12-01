function fish_prompt
    set -l last_status $status
    set -l arrow_color (set_color 89b4fa)
    if test $last_status -ne 0
        set arrow_color (set_color f38ba8)
    end

    echo -n -s (set_color cba6f7) (prompt_pwd) " " $arrow_color "> " (set_color normal)
end
