# supress greeting message
set fish_greeting
# disable character globing (?)
set fish_features qmark-noglob

# Docker & Kubernetes
alias dc="docker compose"
alias tf="terraform"

fish_add_path "$HOME/go/bin"
fish_add_path "$HOME/.cargo/bin"

# brew lives in /opt/homebrew on both macOS and Linux, so check for it, not the OS
if test -x /opt/homebrew/bin/brew
	alias bubu="brew update; and brew outdated; and brew upgrade -y; and brew cleanup"
	/opt/homebrew/bin/brew shellenv fish | source
end

if status is-interactive 
	base16-snazzy

	if command -q kubectl
		alias k="kubectl"
		kubectl completion fish | source
	end

	if command -q direnv
		direnv hook fish | source
	end

	if command -q fnm
		fnm env --corepack-enabled | source
	end
end


if not contains $HOME/.local/bin $PATH
    fish_add_path "$HOME/.local/bin"
end
