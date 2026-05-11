function dev
    if test (count $argv) -eq 0
        echo "Usage: dev <name>"
        return 1
    end

    set name $argv[1]
    set db_path ~/Documents/dbs/$name
    set project_path ~/Documents/projects/$name
    set found 0

    if test -d $db_path
        set found 1
        konsole --new-tab --workdir $db_path -e fish -c "echo '🗄 PocketBase: $name'; $db_path/pocketbase serve; exec fish" &
    else
        echo "⚠ No dbs/$name found, skipping."
    end

    if test -d $project_path
        set found 1
        konsole --new-tab --workdir $project_path -e fish -c "echo '📁 Opening Zed: $name'; zed ." &
        konsole --new-tab --workdir $project_path -e fish -c "echo '⚡ Bun dev: $name'; bun dev; exec fish" &
        konsole --new-tab --workdir $project_path -e fish
    else
        echo "⚠ No projects/$name found, skipping."
    end

    if test $found -eq 0
        echo "❌ Neither dbs/$name nor projects/$name exists."
        return 1
    end
end
