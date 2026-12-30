#!/usr/bin/env bash
set -euo pipefail

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

variant="$(tmux show-option -gqv @flynt_variant || true)"
case "$variant" in
  light) ;;
  ""|dark) variant="dark" ;;
  *)
    tmux display-message "flynt-tmux: unknown @flynt_variant '$variant' (expected 'dark' or 'light'), defaulting to 'dark'"
    variant="dark"
    ;;
esac

tmux source-file "$CURRENT_DIR/themes/flynt-${variant}.conf"

status_left="$(tmux show-option -gqv @flynt_status_left || true)"
if [[ -n "$status_left" ]]; then
  tmux set-option -g status-left "$status_left"
fi

status_right="$(tmux show-option -gqv @flynt_status_right || true)"
if [[ -n "$status_right" ]]; then
  tmux set-option -g status-right "$status_right"
fi
