# --- Universal Terminal Title Handler ---

# 1. The core function to set the title
title() {
    export CUSTOM_BITNOM_TITLE="$1"
    # Print the escape sequence directly
    printf "\033]0;%s\a" "$1"
}

# 2. The Refresher Logic
_title_refresher() {
    # Re-apply custom title if it exists
    if [ -n "$CUSTOM_BITNOM_TITLE" ]; then
        printf "\033]0;%s\a" "$CUSTOM_BITNOM_TITLE"
    fi
}

# 3. Detect Shell and Attach Hook
if [ -n "$ZSH_VERSION" ]; then
    # ZSH Logic: Add to the precmd array (runs before every prompt)
    autoload -Uz add-zsh-hook
    add-zsh-hook precmd _title_refresher
elif [ -n "$BASH_VERSION" ]; then
    # BASH Logic: Append to PROMPT_COMMAND
    # We use a helper to ensure we don't destroy existing hooks like mise
    export PROMPT_COMMAND="_title_refresher${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
    
    # Clean the Bash PS1 of its default title-setting sequences
    export PS1=$(echo "$PS1" | sed 's/\\\[\\e\]0;.*\\a\\\]//g')
fi
