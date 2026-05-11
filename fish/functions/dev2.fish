function dev2
    if test (count $argv) -eq 0
        echo "Usage: dev <name>"
        return 1
    end

    set name $argv[1]
    set db_path ~/Documents/dbs/{$name}_db
    set project_path ~/Documents/projects/$name
    set found 0

    if set -q KITTY_PID
        set _term kitty
    else
        set _term konsole
    end

    if test -d $project_path
        set found 1
        if test $_term = kitty
            kitty @ launch --type=tab --cwd $project_path fish -c "echo '📁 Opening Zed: $name'; zed .; exec fish"
            kitty @ launch --type=tab --cwd $project_path fish -c "echo '⚡ Bun dev: $name'; bun dev; exec fish"
        else
            konsole --new-tab --workdir $project_path -e fish -c "echo '📁 Opening Zed: $name'; zed .; exec fish" &
            konsole --new-tab --workdir $project_path -e fish -c "echo '⚡ Bun dev: $name'; bun dev; exec fish" &
        end
    else
        echo "⚠ No projects/$name found, skipping."
    end

    if test -d $db_path
        set found 1
        cd $db_path
        echo "🗄 PocketBase: $name"
        ./pocketbase serve
    else
        echo "⚠ No dbs/$name found, skipping."
    end

    if test $found -eq 0
        echo "❌ Neither dbs/$name nor projects/$name exists."
        return 1
    end
end
