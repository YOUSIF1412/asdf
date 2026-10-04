local volume_file = os.getenv("HOME") .. "/.config/mpv/last_volume.txt"

-- Read saved volume on startup
local f = io.open(volume_file, "r")
if f then
    local vol = f:read("*n")
    f:close()
    if vol then mp.set_property_number("volume", vol) end
end

-- Save current volume on shutdown
mp.register_event("shutdown", function()
    local current_vol = mp.get_property_number("volume")
    if current_vol then
        local fw = io.open(volume_file, "w")
        if fw then
            fw:write(current_vol)
            fw:close()
        end
    end
end)
