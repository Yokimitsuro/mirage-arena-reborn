-- Permanent OpenKH loader for BBSPSPNet.
-- BBSPSPNet.dll is provided by this same mod under scripts/io_packages.

local function Log(message)
    ConsolePrint("[BBSPSPNet Loader] " .. tostring(message))
end

function _OnInit()
    Log("initializing")

    local ok, result = pcall(require, "BBSPSPNet")
    if not ok then
        Log("ERROR loading BBSPSPNet.dll: " .. tostring(result))
        return
    end

    Log("BBSPSPNet.dll loaded successfully")
end

function _OnFrame()
    -- Networking and game hooks run inside the DLL.
end
