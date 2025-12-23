#!/usr/bin/env bash

# Read input from Claude Code
input=$(cat)

# Debug: save input for troubleshooting
echo "$input" > ~/.claude/statusline_debug.json

# Extract model name (remove "Claude " prefix)
model=$(echo "$input" | jq -r '.model.display_name' | sed 's/Claude //')

# Extract usage information
usage=$(echo "$input" | jq '.context_window.current_usage')

if [ "$usage" != "null" ]; then
    # Parse token usage
    input_tokens=$(echo "$usage" | jq '.input_tokens')
    cache_creation=$(echo "$usage" | jq '.cache_creation_input_tokens')
    cache_read=$(echo "$usage" | jq '.cache_read_input_tokens')
    output_tokens=$(echo "$usage" | jq '.output_tokens')

    # Calculate totals
    total_input=$((input_tokens + cache_creation + cache_read))
    size=$(echo "$input" | jq '.context_window.context_window_size')
    pct=$((total_input * 100 / size))
    total_k=$(((total_input + output_tokens) / 1000))
    size_k=$((size / 1000))

    # Calculate cost in INR (assuming $1 = ₹90)
    cost_usd=$(echo "$input" | jq -r '.cost.total_cost_usd // 0')
    cost_inr=$(echo "$cost_usd" | awk '{printf "%.2f", $1 * 90}')

    # Build context progress bar (15 chars wide)
    bar_width=15
    filled=$((pct * bar_width / 100))
    empty=$((bar_width - filled))
    bar=""
    for ((i=0; i<filled; i++)); do bar+="█"; done
    for ((i=0; i<empty; i++)); do bar+="░"; done

    # Output with colors: Blue model, Yellow tokens, Gray bar, Green percentage, Magenta cost
    printf "\033[34m[${model}]\033[0m \033[2;90m|\033[0m \033[33m${total_k}K/${size_k}K\033[0m \033[2;90m|\033[0m \033[90m${bar}\033[0m \033[32m${pct}%%\033[0m \033[2;90m|\033[0m \033[35m₹${cost_inr}\033[0m\n"
else
    # No usage data available yet
    printf "\033[34m[${model}]\033[0m\n"
fi
