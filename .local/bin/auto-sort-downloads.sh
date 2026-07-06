#!/bin/bash
DOWNLOAD_DIR="$HOME/Downloads"

# Mapping of internal category to default folder name
declare -A DEFAULT_NAMES=(
    ["apps"]="apps"
    ["documents"]="documents"
    ["pdf"]="pdf"
    ["videos"]="videos"
    ["code"]="code"
    ["images"]="images"
    ["archives"]="archives"
    ["music"]="music"
    ["datasets"]="datasets"
    ["fonts"]="fonts"
)

# Function to find or create a folder based on its marker tag
get_dest_folder() {
    local cat="$1"
    local tag=".sort_tag_$cat"
    local default_name="${DEFAULT_NAMES[$cat]}"
    
    # Attempt to locate a folder containing the marker tag (limit to 2 levels)
    local found_path=$(find "$DOWNLOAD_DIR" -maxdepth 2 -name "$tag" -printf '%h\n' | head -n 1)
    
    if [ -n "$found_path" ]; then
        echo "$found_path"
    else
        # Not found, initialize default directory with marker
        local dest="$DOWNLOAD_DIR/$default_name"
        mkdir -p "$dest"
        touch "$dest/$tag"
        echo "$dest"
    fi
}

# Ensure all enabled folders/tags exist at startup
for cat in "${!DEFAULT_NAMES[@]}"; do
    get_dest_folder "$cat" > /dev/null
done

# Function to move a file while handling duplicates
move_file() {
    local file="$1"
    local dest_folder="$2"
    local filename=$(basename "$file")
    local dest_path="$dest_folder/$filename"
    local counter=1

    while [ -e "$dest_path" ]; do
        local name="${filename%.*}"
        local ext="${filename##*.}"
        if [ "$name" == "$ext" ]; then
            dest_path="$dest_folder/${name}_$counter"
        else
            dest_path="$dest_folder/${name}_$counter.$ext"
        fi
        counter=$((counter + 1))
    done

    mv "$file" "$dest_path"
}

sort_existing_files() {
    find "$DOWNLOAD_DIR" -maxdepth 1 -type f | while IFS= read -r FILE; do
        if [ ! -s "$FILE" ]; then continue; fi
        
        EXT="${FILE##*.}"
        EXT="${EXT,,}"

        case "$EXT" in
            pdf) [ -v DEFAULT_NAMES[pdf] ] && move_file "$FILE" "$(get_dest_folder pdf)" ;;
            doc|docx|odt|rtf|txt|ppt|pptx|xls|xlsx|ods|odp|odg|epub|md|tex) [ -v DEFAULT_NAMES[documents] ] && move_file "$FILE" "$(get_dest_folder documents)" ;;
            jpg|jpeg|png|gif|webp|svg|bmp|tiff|tif|ico|heic|raw) [ -v DEFAULT_NAMES[images] ] && move_file "$FILE" "$(get_dest_folder images)" ;;
            mp4|mkv|webm|avi|mov|flv|wmv|3gp|ts|vob|m4v) [ -v DEFAULT_NAMES[videos] ] && move_file "$FILE" "$(get_dest_folder videos)" ;;
            mp3|wav|flac|ogg|aac|wma|m4a|opus|aiff) [ -v DEFAULT_NAMES[music] ] && move_file "$FILE" "$(get_dest_folder music)" ;;
            zip|tar|gz|rar|7z|bz2|xz|zst|cab|iso) [ -v DEFAULT_NAMES[archives] ] && move_file "$FILE" "$(get_dest_folder archives)" ;;
            py|cpp|c|h|hpp|sh|js|ipynb|html|css|ts|jsx|tsx|go|rs|java|rb|php|swift|kt|vue|yaml|yml|toml|r) [ -v DEFAULT_NAMES[code] ] && move_file "$FILE" "$(get_dest_folder code)" ;;
            csv|json|xml|sql|tsv|parquet) [ -v DEFAULT_NAMES[datasets] ] && move_file "$FILE" "$(get_dest_folder datasets)" ;;
            appimage|deb|rpm|snap|flatpak) [ -v DEFAULT_NAMES[apps] ] && move_file "$FILE" "$(get_dest_folder apps)" ;;
            ttf|otf|woff|woff2) [ -v DEFAULT_NAMES[fonts] ] && move_file "$FILE" "$(get_dest_folder fonts)" ;;
        esac
    done
}

if [ "$1" = "--sort" ] || [ "$1" = "-s" ]; then
    sort_existing_files
    exit 0
fi

sort_existing_files

inotifywait -m -e close_write,moved_to --format "%w%f" "$DOWNLOAD_DIR" | while IFS= read -r FILE
do
    if [ -d "$FILE" ] || [ ! -s "$FILE" ]; then continue; fi
    EXT="${FILE##*.}"
    EXT="${EXT,,}"

    case "$EXT" in
        pdf) [ -v DEFAULT_NAMES[pdf] ] && move_file "$FILE" "$(get_dest_folder pdf)" ;;
        doc|docx|odt|rtf|txt|ppt|pptx|xls|xlsx|ods|odp|odg|epub|md|tex) [ -v DEFAULT_NAMES[documents] ] && move_file "$FILE" "$(get_dest_folder documents)" ;;
        jpg|jpeg|png|gif|webp|svg|bmp|tiff|tif|ico|heic|raw) [ -v DEFAULT_NAMES[images] ] && move_file "$FILE" "$(get_dest_folder images)" ;;
        mp4|mkv|webm|avi|mov|flv|wmv|3gp|ts|vob|m4v) [ -v DEFAULT_NAMES[videos] ] && move_file "$FILE" "$(get_dest_folder videos)" ;;
        mp3|wav|flac|ogg|aac|wma|m4a|opus|aiff) [ -v DEFAULT_NAMES[music] ] && move_file "$FILE" "$(get_dest_folder music)" ;;
        zip|tar|gz|rar|7z|bz2|xz|zst|cab|iso) [ -v DEFAULT_NAMES[archives] ] && move_file "$FILE" "$(get_dest_folder archives)" ;;
        py|cpp|c|h|hpp|sh|js|ipynb|html|css|ts|jsx|tsx|go|rs|java|rb|php|swift|kt|vue|yaml|yml|toml|r) [ -v DEFAULT_NAMES[code] ] && move_file "$FILE" "$(get_dest_folder code)" ;;
        csv|json|xml|sql|tsv|parquet) [ -v DEFAULT_NAMES[datasets] ] && move_file "$FILE" "$(get_dest_folder datasets)" ;;
        appimage|deb|rpm|snap|flatpak) [ -v DEFAULT_NAMES[apps] ] && move_file "$FILE" "$(get_dest_folder apps)" ;;
        ttf|otf|woff|woff2) [ -v DEFAULT_NAMES[fonts] ] && move_file "$FILE" "$(get_dest_folder fonts)" ;;
    esac
done
