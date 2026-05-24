#!/usr/bin/env bash

SCHEME=$(tinty current)
OUT="$HOME/.config/waybar/colors.css"

declare -A palette
while read -r key hex; do
    palette[$key]="$hex"

done < <(
    { tinty list --json; tinty list --custom-schemes --json; } | \
    jq -r ".[] | select(.id == \"$SCHEME\") | .palette | to_entries[] | \"\(.key) \(.value.hex | join(\"\"))\""
)

cat > "$OUT" << EOF
@define-color base00    #${palette[base00]};
@define-color base01    #${palette[base01]};
@define-color base02    #${palette[base02]};
@define-color base03    #${palette[base03]};
@define-color base04    #${palette[base04]};
@define-color base05    #${palette[base05]};
@define-color base06    #${palette[base06]};
@define-color base07    #${palette[base07]};
@define-color base08    #${palette[base08]};
@define-color base09    #${palette[base09]};
@define-color base0A    #${palette[base0A]};
@define-color base0B    #${palette[base0B]};
@define-color base0C    #${palette[base0C]};
@define-color base0D    #${palette[base0D]};
@define-color base0E    #${palette[base0E]};
@define-color base0F    #${palette[base0F]};
EOF

BT=$(printf '\xef\x8a\x94')
sed -i "s|<span color='#[0-9a-fA-F]*'>${BT}</span>|<span color='#${palette[base0D]}'>${BT}</span>|g" ~/.config/waybar/config

WIFI=$(printf '\xef\x87\xab')
sed -i "s|<span color='#[0-9a-fA-F]*'>${WIFI}</span>|<span color='#${palette[base0F]}'>${WIFI}</span>|g" ~/.config/waybar/config

pkill waybar; waybar &
