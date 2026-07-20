function switchToHdr()
    mp.set_property("target-colorspace-hint","yes")  -- Enable target colorspace hint
    mp.set_property("target-trc","pq")               -- Set target transfer characteristic to PQ
    mp.set_property("target-prim","bt.2020")         -- Set target primaries to BT.2020
    mp.set_property("vf=format:dolbyvision","yes")   -- Enable Dolby Vision format
    hdrMode = true
end

function switchToSdr()
    mp.set_property("target-colorspace-hint","no")
    mp.set_property("target-trc","bt.1886")
    mp.set_property("target-prim","bt.709")
    mp.set_property("vf=format:dolbyvision","no")
    hdrMode = false
end

hdrMode = false
function toggleHdr()
    if hdrMode then
        switchToSdr()
    else
        switchToHdr()
    end
    miniMode = not miniMode
end

mp.add_key_binding("h", "hdrSwitch", toggleHdr)