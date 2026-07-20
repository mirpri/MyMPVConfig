function switchToMini()
    mp.set_property("fullscreen", "no")
    mp.set_property("current-window-scale", "0.3")
    mp.set_property("sub-scale", "2.5")
    mp.set_property("ontop", "yes")
    mp.set_property("border", "no")
end

function switchToNormal()
    mp.set_property("current-window-scale", "1")
    mp.set_property("sub-scale", "1")
    mp.set_property("ontop", "no")
    mp.set_property("border", "yes")
end

miniMode = false
function toggleMini()
    if miniMode then
        switchToNormal()
    else
        switchToMini()
    end
    miniMode = not miniMode
end

mp.add_key_binding("Alt+m", "miniMode", toggleMini)