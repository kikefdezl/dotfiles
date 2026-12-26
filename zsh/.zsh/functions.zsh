# --- VENV ---
venv() {
    # use `venv` to activate a venv in the CWD

    # Check if already activated
    if [[ "$VIRTUAL_ENV" != "" ]]; then
        echo -e "\n\e[1;33mDeactivating current virtual environment...\e[0m"
        deactivate
        return
    fi

    # Check if the venv directory exists
    if [ -d ".venv" ]; then
        echo -e "\n\e[1;33mActivating virtual environment...\e[0m"
        source .venv/bin/activate
    else
        echo -e "\n\e[1;33mCreating and activating virtual environment...\e[0m"
        uv venv 
        source .venv/bin/activate
    fi
}

# --- SIT/STAND ---
HOME_ASSISTANT_URL=http://192.168.1.203:8123
sit() {
    if output=$(curl -sSf -X POST "$HOME_ASSISTANT_URL/api/services/script/sit" \
        -H "Authorization: Bearer $HOME_ASSISTANT_BEARER_TOKEN" 2>&1); then
        echo "OK!"
    else
        echo "Failed: $output"
    fi
}
stand(){
    if output=$(curl -sSf -X POST "$HOME_ASSISTANT_URL/api/services/script/stand" \
        -H "Authorization: Bearer $HOME_ASSISTANT_BEARER_TOKEN" 2>&1); then
        echo "OK!"
    else
        echo "Failed: $output"
    fi
}

# --- HEADPHONES / SPEAKERS ---
change_to_audio_device() {
    local device_name="$1"
    local sink_id=$(wpctl status | awk '/Sinks:/,/Sources:/' | grep -i "$device_name" | grep -oP '\d+' | head -1)

    if [ -z "$sink_id" ]; then
        echo "Error: Sink matching '$device_name' not found"
        return 1
    fi

    wpctl set-default "$sink_id"
    echo "Switched to $device_name (ID: $sink_id)"
}
headphones() {
    change_to_audio_device "hyperx"
}
speakers() {
    change_to_audio_device "pcm2704"
}

# --- GITLAB ---

mrurl() {
    glab mr list -Fjson --source-branch $(git rev-parse --abbrev-ref HEAD) |
        jq '.[0].web_url' |
        tr -d '"'
}

mrcopy() {
    mrurl | wl-copy
}

mropen() {
    xdg-open $(mrurl)
}


# --- LINEAR ---

ticket() {
    git rev-parse --abbrev-ref HEAD |
        cut -d '-' -f1,2
}

ticketurl() {
    echo https://linear.app/olivaw/issue/$(ticket)
}

ticketopen() {
    xdg-open $(ticketurl)
}
