#!/usr/bin/env bash

top_ips() {
    local log="$1"
    if [[ ! -f $log ]]; then
        echo "Error: '$log' is not a file." >&2
        return 1
    fi

    echo "Top 5 IP addresses with the most requests:"
    awk '{print $1}' "$log" \
        | sort | uniq -c | sort -rn | head -5 \
        | awk '{print $2 " - " $1 " requests"}'
}

top_paths() {
    local log="$1"
    if [[ ! -f $log ]]; then
        echo "Error: '$log' is not a file." >&2
        return 1
    fi

    echo "Top 5 most requested paths:"
    awk -F'"' '{split($2, r, " "); print r[2]}' "$log" \
        | sort | uniq -c | sort -rn | head -5 \
        | awk '{print $2 " - " $1 " requests"}'
}

top_status_codes() {
    local log="$1"
    if [[ ! -f $log ]]; then
        echo "Error: '$log' is not a file." >&2
        return 1
    fi

    echo "Top 5 response status codes:"
    awk -F'"' '{split($3, a, " "); print a[1]}' "$log" \
        | sort | uniq -c | sort -rn | head -5 \
        | awk '{print $2 " - " $1 " requests"}'
}

top_user_agents() {
    local log="$1"
    if [[ ! -f $log ]]; then
        echo "Error: '$log' is not a file." >&2
        return 1
    fi
    echo "Top 5 user agents:"
    awk -F'"' '{print $6}' "$log" \
        | sort | uniq -c | sort -rn | head -5 \
        | awk '{count = $1; $1 = ""; sub(/^ /, ""); print $0 " - " count " requests"}'
}

top_ips "$1"
top_paths "$1"
top_status_codes "$1"
top_user_agents "$1"