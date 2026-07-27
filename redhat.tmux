#!/usr/bin/env bash
# tmux-redhat — A Red Hat branded status bar theme for tmux
# https://github.com/riccardo-forina/tmux-redhat

get_option() {
  local value
  value=$(tmux show-option -gqv "$1")
  echo "${value:-$2}"
}

main() {
  local icon max_len max_plus title

  icon=$(get_option "@redhat_icon" $'\U000F111B')
  max_len=$(get_option "@redhat_title_max_len" "25")
  max_plus=$((max_len + 1))

  # Powerline round separators
  local lhc=''  # left half-circle U+E0B6
  local rhc=''  # right half-circle U+E0B4

  # Title with ellipsis on truncation
  title="#{=${max_len}:pane_title}#{?#{m:?*,#{=${max_plus}:pane_title}},…,}"

  # ── Red Hat brand colors ──
  # red-50: #EE0000  red-60: #A60000
  # gray-70: #383838  gray-80: #292929  gray-10: #F2F2F2

  # Status bar
  tmux set -g status-style "bg=#FFFFFF,fg=#333333"
  tmux set -g status-left " #[fg=#A60000,bg=#FFFFFF]${icon} #[fg=#333333,bg=#FFFFFF,bold] #S  "
  tmux set -g status-left-style "default"
  tmux set -g status-left-length 30
  tmux set -g status-right ""

  # Active tab: pill-in-pill (red-50 badge, red-60 title)
  tmux set -g window-status-current-format \
    "#[fg=#EE0000,bg=#FFFFFF]${lhc}#[fg=#FFFFFF,bg=#EE0000] #I #[fg=#EE0000,bg=#A60000]${rhc}#[fg=#FFFFFF,bg=#A60000] ${title} #[fg=#A60000,bg=#FFFFFF]${rhc}"

  # Inactive tab: pill-in-pill (gray-70 badge, gray-80 title)
  tmux set -g window-status-format \
    "#[fg=#383838,bg=#FFFFFF]${lhc}#[fg=#FFFFFF,bg=#383838] #I #[fg=#383838,bg=#292929]${rhc}#[fg=#F2F2F2,bg=#292929] ${title} #[fg=#292929,bg=#FFFFFF]${rhc}"

  tmux set -g window-status-separator " "

  # Pane borders
  tmux set -g pane-border-lines single
  tmux set -g pane-border-style "fg=#383838"
  tmux set -g pane-active-border-style "fg=#A60000"
}

main
