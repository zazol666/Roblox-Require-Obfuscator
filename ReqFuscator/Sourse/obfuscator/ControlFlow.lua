package.path = "./?.lua;" .. package.path
local Logger = require("Logger")

local ControlFlow = {}
math.randomseed(os.clock())
-----------------CONTROL_FLOW------------------------------------

function ControlFlow:CFFunction()
    return [[
local tempfunc = nil;
local function private_CF(num)
   local temp = num*2
   return (temp^4)
end
    ]]

end
function ControlFlow:GenCFF(str)
   local CFF_random = math.random(100,1000)
    return [[
if ]] .. CFF_random * 1.2 ..[[ < private_CF(]] .. CFF_random * 2 ..[[) then
if ]] .. CFF_random * 1.5 ..[[ < private_CF(]] .. CFF_random * 3 ..[[) then
if ]] .. CFF_random * 2.1 ..[[ < private_CF(]] .. CFF_random * 5 ..[[) then
if ]] .. CFF_random * 0.9 ..[[ < private_CF(]] .. CFF_random * 1 ..[[) then
if ]] .. CFF_random * 13.9 ..[[ < private_CF(]] .. CFF_random * 23.9 ..[[) then
tempfunc = function(x) return x*3 - 5 end;
if ]] .. CFF_random * 2.4 ..[[ < private_CF(]] .. CFF_random * 5 ..[[) then
if ]] .. CFF_random * 13.9 ..[[ < private_CF(]] .. CFF_random * 1.3 ..[[) then
if ]] .. CFF_random * 2.7 ..[[ < private_CF(]] .. CFF_random * 23.9 ..[[) then
do 
local temp = ]] .. CFF_random * 2.7 ..[[;
while temp > ]] .. CFF_random * 2.2 ..[[ do
if tempfunc(]] .. CFF_random * 2.7 ..[[) < private_CF(]] .. CFF_random * 23.9 ..[[) then 
local temp2 = ]] .. CFF_random * 2.4 ..[[;
while temp2 > ]] .. CFF_random * 2.1 ..[[ do

]].. str..[[


temp2 = temp2-]] .. CFF_random * 2.4 ..[[;
 end
 temp = temp - ]] .. CFF_random * 2.7 ..[[;
 end
end
end
end
end
end
end
end
end
end
end
    
    ]]

end

return ControlFlow