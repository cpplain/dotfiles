function rename_session --description "Rename the rex session this terminal belongs to"
    if test (count $argv) -eq 0; or contains -- $argv[1] -h --help
        echo "Usage: rename_session <label>"
        echo "Examples:"
        echo "  rename_session dotfiles"
        echo "  rename_session api refactor"
        return 1
    end

    if not set -q REX_BLOCK
        echo "Error: Not running in a rex terminal"
        return 1
    end

    rex session rename $REX_BLOCK (string join ' ' -- $argv)
end
