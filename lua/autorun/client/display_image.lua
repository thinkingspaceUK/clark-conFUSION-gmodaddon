-- === SETTINGS ===
local USE_VIDEO = true -- Set to true for video, false for image
local VIDEO_URL = "https://example.com" -- Direct .webm link (used when USE_VIDEO = true)
local IMAGE_PATH = "clark-conFUSION-gmodaddon/banner.jpg" -- Local image path in materials/ (used when USE_VIDEO = false or HTML is disabled)
local DISPLAY_TIME = 5 -- Seconds before disappearing
-- ================

local function ShowLocalImage()
    local img = vgui.Create("DImage")
    img:SetSize(ScrW(), ScrH())
    img:SetPos(0, 0)
    img:SetImage(IMAGE_PATH)
    img:SetKeepAspect(true)

    timer.Simple(DISPLAY_TIME, function()
        if IsValid(img) then
            img:Remove()
        end
    end)
end

local function ShowJoinMedia()
    if USE_VIDEO and GetConVar("cl_enablehtml"):GetBool() then
        local html = vgui.Create("DHTML")
        html:SetSize(ScrW(), ScrH())
        html:SetPos(0, 0)
        html:SetMouseInputEnabled(false)

        html:SetHTML([[
            <!DOCTYPE html>
            <html>
            <head>
                <style>
                    html, body {
                        margin: 0;
                        padding: 0;
                        width: 100%;
                        height: 100%;
                        background: transparent;
                        overflow: hidden;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                    }
                    video {
                        width: 100vw;
                        height: 100vh;
                        object-fit: contain;
                    }
                </style>
            </head>
            <body>
                <video src="]] .. VIDEO_URL .. [[" autoplay playsinline></video>
            </body>
            </html>
        ]])

        timer.Simple(DISPLAY_TIME, function()
            if IsValid(html) then
                html:Remove()
            end
        end)
    else
        ShowLocalImage()
    end
end

hook.Add("InitPostEntity", "ShowMediaOnJoin", ShowJoinMedia)
