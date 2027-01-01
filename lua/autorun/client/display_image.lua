local function ShowJoinImage()
    local img = vgui.Create("DImage")
    img:SetSize(ScrW(), ScrH()) -- Expands the container to fill the entire screen
    img:SetPos(0, 0)
    img:SetImage("clark-conFUSION-gmodaddon/banner.jpg")
    img:SetKeepAspect(true) -- Scales as large as possible without distorting aspect ratio

    -- Remove after 5 seconds
    timer.Simple(5, function()
        if IsValid(img) then
            img:Remove()
        end
    end)
end

hook.Add("InitPostEntity", "ShowImageOnJoin", ShowJoinImage)
