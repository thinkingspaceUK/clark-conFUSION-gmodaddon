local function ShowJoinImage()
    -- create el panelino
    local panel = vgui.Create("DPanel")
    panel:SetSize(512, 256) -- match image dimensions
    panel:Center()
    panel:SetPaintBackground(false) -- slimes out bg

    -- load img
    local img = vgui.Create("DImage", panel)
    img:Dock(FILL)
    img:SetImage("clark-conFUSION-gmodaddon/banner.jpg")

    -- 5 sec removal timer
    timer.Simple(5, function()
        if IsValid(panel) then
            panel:Remove()
        end
    end)
end

-- runs the NANOSECOND you load in
hook.Add("InitPostEntity", "ShowImageOnJoin", ShowJoinImage)

