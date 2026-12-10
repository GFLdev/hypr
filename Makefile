# Every variable can be overridden on the command line, for example:
#   make reload HYPRCTL=/path/to/hyprctl
#
# Icons, cursor and GTK/Qt theme are set in ~/Repos/nixos/home.nix.

# Settings

HYPRCTL      ?= hyprctl

.DEFAULT_GOAL := help

##@ General

.PHONY: help
help: ## Show this help
	@awk 'BEGIN {FS = ":.*## "} \
		/^##@/ {printf "\n%s\n", substr($$0, 5)} \
		/^[a-z0-9-]+:.*## / {printf "  make %-20s %s\n", $$1, $$2}' Makefile

##@ Hyprland

.PHONY: reload
reload: ## Reload hyprland.lua and show config errors
	$(HYPRCTL) reload
	$(HYPRCTL) configerrors

.PHONY: errors
errors: ## Show config errors
	$(HYPRCTL) configerrors

.PHONY: launcher
launcher: ## Restart the hyprlauncher daemon (picks up hyprtoolkit.conf and icon changes)
	systemctl --user restart hyprlauncher

.PHONY: lock
lock: ## Lock the screen with hyprlock (same as SUPER + X)
	pgrep -x hyprlock >/dev/null || hyprlock

.PHONY: bar
bar: ## Restart the status bar (picks up astal/bar.py and astal/style.css changes)
	systemctl --user restart astal-bar

.PHONY: wallpaper
wallpaper: ## Restart hyprpaper (picks up hyprpaper.conf changes)
	systemctl --user restart hyprpaper
