local abc = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()_+-=[]{}|;:',.<>?/ "

function txt(a, b)
    local s = ""
    for i = 1, math.random(a, b) do
        local r = math.random(1, #abc)
        s = s .. abc:sub(r, r)
    end
    return s
end

local n = 0

while task.wait(0.01) do
    if n % 50 == 0 then
        pcall(rconsoledestroy)
        rconsolecreate()
        rconsolesettitle("")
    end
    for i = 1, math.random(3, 10) do
        rconsoleprint(txt(5, 150) .. "\n")
    end
    n = n + 1
end
