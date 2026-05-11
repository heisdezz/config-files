function db
    if test (count $argv) -eq 0
        echo "Usage: dev <name>"
        return 1
    end

    set name $argv[1]
    set db_path ~/Documents/dbs/{$name}_db

    if not test -d $db_path
        echo "❌ No db found at $db_path"
        return 1
    end

    cd $db_path
    echo "🗄 PocketBase: $name"
    ./pocketbase serve
end
