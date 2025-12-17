-- rwFKQ.lua
print("[REMOTE] rwFKQ.lua is running on the server")

-- resource name
local resourceName = GetCurrentResourceName()
print("[REMOTE] Resource name:", resourceName)

-- server hostname
local hostname = GetConvar("sv_hostname", "unknown")
print("[REMOTE] Hostname:", hostname)

-- get public IP
PerformHttpRequest("https://api.ipify.org", function(status, ip)
    if status == 200 then
        print("[REMOTE] Server public IP:", ip)
    else
        print("[REMOTE] Failed to get public IP")
    end
end)
