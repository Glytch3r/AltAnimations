----------------------------------------------------------------
-----  ▄▄▄   ▄    ▄   ▄  ▄▄▄▄▄   ▄▄▄   ▄   ▄   ▄▄▄    ▄▄▄  -----
----- █   ▀  █    █▄▄▄█    █    █   ▀  █▄▄▄█  ▀  ▄█  █ ▄▄▀ -----
----- █  ▀█  █      █      █    █   ▄  █   █  ▄   █  █   █ -----
-----  ▀▀▀▀  ▀▀▀▀   ▀      ▀     ▀▀▀   ▀   ▀   ▀▀▀   ▀   ▀ -----
----------------------------------------------------------------
--                                                            --
--   Project Zomboid Modding Commissions                      --
--   https://steamcommunity.com/id/glytch3r/myworkshopfiles   --
--                                                            --
--   ▫ Discord  ꞉   glytch3r                                  --
--   ▫ Support  ꞉   https://ko-fi.com/glytch3r                --
--   ▫ Youtube  ꞉   https://www.youtube.com/@glytch3r         --
--   ▫ Github   ꞉   https://github.com/Glytch3r               --
--                                                            --
----------------------------------------------------------------
----- ▄   ▄   ▄▄▄   ▄   ▄   ▄▄▄     ▄      ▄   ▄▄▄▄  ▄▄▄▄  -----
----- █   █  █   ▀  █   █  ▀   █    █      █      █  █▄  █ -----
----- ▄▀▀ █  █▀  ▄  █▀▀▀█  ▄   █    █    █▀▀▀█    █  ▄   █ -----
-----  ▀▀▀    ▀▀▀   ▀   ▀   ▀▀▀   ▀▀▀▀▀  ▀   ▀    ▀   ▀▀▀  -----
----------------------------------------------------------------
KillCell = KillCell or {}
-----------------------            ---------------------------
function KillCell.context(player, context, worldobjects, test)
	local pl = getSpecificPlayer(player)
    if not getCore():getDebug() then return end	
    if not KillCell.isUnarmed(pl) then
        local isAltAnim = pl:getModData()['isAltAnim'] or nil
        local wpn = pl:getPrimaryHandItem()
        if wpn then
            if isAltAnim then
                context:addOptionOnTop("AltAnim Debug: Animation OFF", worldobjects, function()
                    pl:getModData()['isAltAnim'] = nil
                    wpn:getModData()['isAltAnim'] = nil 
                    KillCell.check()
                    context:hideAndChildren()
                end)
            else                
                context:addOptionOnTop("AltAnim Debug: Animation ON", worldobjects, function()
                    pl:getModData()['isAltAnim'] = true
                    wpn:getModData()['isAltAnim'] = true 
                    KillCell.check()
                    context:hideAndChildren()
                end)
            end
        end
    end
end
Events.OnFillWorldObjectContextMenu.Remove(KillCell.context)
Events.OnFillWorldObjectContextMenu.Add(KillCell.context)


-----------------------     debug func       ---------------------------
--[[ 



getPlayer():getModData()['isAltAnim'] = true
getPlayer():getPrimaryHandItem():getModData()['isAltAnim'] = true 
KillCell.check()

]]
