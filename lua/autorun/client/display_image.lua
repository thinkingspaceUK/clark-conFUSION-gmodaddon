-- === SETTINGS ===
local USE_VIDEO = true -- true = play full VIDEO_URL, false = show IMAGE_PATH
local VIDEO_URL = "https://example.com" -- Paste your direct .webm link here
local IMAGE_PATH = "clark-conFUSION-gmodaddon/banner.jpg" -- Local image in materials/ (used if USE_VIDEO = false, or if HTML is disabled)
local IMAGE_DISPLAY_TIME = 5 -- Seconds before the fallback image disappears
-- ================

local activePanel = nil

local function ShowLocalImage()
    if IsValid(activePanel) then activePanel:Remove() end

    local img = vgui.Create("DImage")
    img:SetSize(ScrW(), ScrH())
    img:SetPos(0, 0)
    img:SetImage(IMAGE_PATH)
    img:SetKeepAspect(true)
    activePanel = img

    timer.Simple(IMAGE_DISPLAY_TIME, function()
        if IsValid(img) then
            img:Remove()
        end
    end)
end

local function ShowJoinMedia()
    if USE_VIDEO and GetConVar("cl_enablehtml"):GetBool() then
        if IsValid(activePanel) then activePanel:Remove() end

        local html = vgui.Create("DHTML")
        html:SetSize(ScrW(), ScrH())
        html:SetPos(0, 0)
        html:SetMouseInputEnabled(false)
        activePanel = html

        -- Closes the panel automatically the exact second the video ends
        html:AddFunction("gmod", "VideoEnded", function()
            if IsValid(html) then
                html:Remove()
            end
        end)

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
                <video src="]] .. VIDEO_URL .. [[" autoplay playsinline onended="gmod.VideoEnded()"></video>
            </body>
            </html>
        ]])
    else
        ShowLocalImage()
    end
end

-- Runs automatically when a player finishes loading into the map
hook.Add("InitPostEntity", "ShowMediaOnJoin", ShowJoinMedia)

-- Type "test_join_media" in console (~) to preview anytime
concommand.Add("test_join_media", ShowJoinMedia)
