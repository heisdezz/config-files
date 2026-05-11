function create-dev
    if test (count $argv) -eq 0
        echo "Usage: create-dev <name>"
        return 1
    end

    set name $argv[1]
    set db_path ~/Documents/dbs/{$name}_db
    set project_path ~/Documents/projects/$name
    set use_proxy 0

    for arg in $argv[2..]
        if test "$arg" = --proxy
            set use_proxy 1
        end
    end

    # Current tab: setup pocketbase db
    mkdir -p $db_path
    cd $db_path

    if test -d $db_path
        if test -x $db_path/pocketbase
            echo "✅ PocketBase already set up, starting..."
            mkdir -p $project_path
            konsole --new-tab --workdir $project_path -e fish -c "zed .; exec fish" &
            ./pocketbase serve
            return
        else if test -f $db_path/pocketbase.zip
            echo "📦 Found zip, extracting..."
            unzip -o pocketbase.zip pocketbase; or return 1
            rm pocketbase.zip
            chmod +x pocketbase
            echo "👤 Upserting superuser..."
            if not ./pocketbase superuser upsert desto4q@gmail.com oghenemaro8
                return 1
            end
            mkdir -p $project_path
            konsole --new-tab --workdir $project_path -e fish -c "zed .; exec fish" &
            echo "🚀 Starting PocketBase server..."
            ./pocketbase serve
            return
        end
    end

    echo "⬇ Downloading latest PocketBase..."
    set pb_zip_url (wget -qO- "https://api.github.com/repos/pocketbase/pocketbase/releases/latest" \
        | grep '"browser_download_url"' \
        | grep 'linux_amd64.zip' \
        | head -1 \
        | sed 's/.*"browser_download_url": "\([^"]*\)".*/\1/')

    if test -z "$pb_zip_url"
        echo "❌ Failed to fetch PocketBase download URL"
        return 1
    end

    if test $use_proxy -eq 1
        set pb_zip_url "https://ghfast.top/$pb_zip_url"
    end

    if not aria2c -x 16 -s 32 -k 1M \
        --min-split-size=1M \
        --max-connection-per-server=16 \
        --file-allocation=none \
        -o pocketbase.zip $pb_zip_url
        return 1
    end

    unzip -o pocketbase.zip pocketbase; or return 1
    rm pocketbase.zip
    chmod +x pocketbase

    echo "👤 Upserting superuser..."
    if not ./pocketbase superuser upsert desto4q@gmail.com oghenemaro8
        return 1
    end

    # Setup done — now open project tab and start server
    mkdir -p $project_path
    konsole --new-tab --workdir $project_path -e fish -c "zed .; exec fish" &

    echo "🚀 Starting PocketBase server..."
    ./pocketbase serve
end
