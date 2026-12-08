-- max-atalhos: meus atalhos padrao
local mainMod = "SUPER"

-- remove os atalhos antigos dessas combinacoes (se a funcao existir)
for _, k in ipairs({ "T", "SPACE", "A", "SHIFT + S" }) do
    pcall(function() hl.unbind(mainMod .. " + " .. k) end)
end

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-wallpaper-app"), { description = "Open wallpaper selector" })
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-launcher"), { description = "Open application launcher" })
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("qs ipc call statusbar focus"), { description = "Open main statusbar" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshot.sh --instant-area-copy"), { description = "Screenshot area to clipboard" })






hl.bind("SUPER + ALT + C", hl.dsp.exec_cmd("kitty --class floating-themes kitten themes"), { description = "Terminal color schemes" })

hl.bind("SUPER + SHIFT + V", hl.dsp.exec_cmd("sh -c 'cliphist wipe && wl-copy --clear'"), { description = "Clear clipboard history" })

hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("kitty --class paleta-live -e ~/.local/bin/paleta-live"), { description = "Color palette (live preview)" })
hl.unbind("SUPER + SPACE")
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("~/.config/ml4w/scripts/ml4w-launcher"), { description = "Launcher" })
