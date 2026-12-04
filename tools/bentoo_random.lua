local __export__ = {}

function __export__.choice(list)
    
    if list == nil then return list end
    return rawget(list, math.random(1, #list))
end


return __export__