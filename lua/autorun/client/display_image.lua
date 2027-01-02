-- === SETTINGS ===
local PLAY_ON_JOIN = true -- true = play automatically on join, false = only play via console command
local USE_VIDEO = true -- true = play VIDEO_URL, false = show IMAGE_PATH
local VIDEO_URL = "https://github.com/thinkingspaceUK/rawusercontentvideohost/raw/main/Chinggis%20khaanii%20Magtaal%20-%20Batzorig%20Vaanchig%20%5Bp_5yt5IX38I%5D.webm" -- Direct .webm link
local IMAGE_PATH = "clark-conFUSION-gmodaddon/banner.jpg" -- Local image fallback in materials/
local IMAGE_DISPLAY_TIME = 5 -- Seconds before image disappears
-- ================

local activePanel = nil

local function StopMedia()
    if IsValid(activePanel) then
        activePanel:Remove()
        activePanel = nil
    end
end

local function ShowLocalImage()
    StopMedia()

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

local function PlayVideo()
    if not GetConVar("cl_enablehtml"):GetBool() then
        ShowLocalImage()
        return
    end

    StopMedia()

    local html = vgui.Create("DHTML")
    html:SetSize(ScrW(), ScrH())
    html:SetPos(0, 0)
    html:SetMouseInputEnabled(false)
    activePanel = html

    -- Automatically closes when the video finishes
    html:AddFunction("gmod", "VideoEnded", function()
        StopMedia()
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
end

local function OnPlayerJoin()
    if not PLAY_ON_JOIN then return end

    if USE_VIDEO then
        PlayVideo()
    else
        ShowLocalImage()
    end
end

-- Runs when you load into the map (if PLAY_ON_JOIN = true)
hook.Add("InitPostEntity", "ShowMediaOnJoin", OnPlayerJoin)

-- Console commands (~)
concommand.Add("play_join_vid", PlayVideo)
concommand.Add("stop_join_vid", StopMedia)
