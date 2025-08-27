package.path = "./?.lua;" .. package.path
local Logger = require("Logger")

local ConstantsEncrypt = {}

local function bxor(a, b)
	local result = 0
	local bit = 1
	while a > 0 or b > 0 do
		local bit1 = a % 2
		local bit2 = b % 2
		if bit1 ~= bit2 then
			result = result + bit
		end
		a = math.floor(a / 2)
		b = math.floor(b / 2)
		bit = bit * 2
	end
	return result
end
local function stream_encrypt(i)
    local r1 = i+i
	local r2 = i*2
	local r3 = r1*4
	return {r1,r2,r3}
end

function ConstantsEncrypt:Encrypt(str,xorKey)
    Logger:Info("Generated xor key "..tostring(xorKey))
   
-----------------ENCRYTION------------------------------------
    local result = ''
	for i = 1,#str do
		local byte = string.byte(str,i)
		local XoredByte = bxor(byte,xorKey)
		local stream_func = stream_encrypt(i)
		local stream1 = stream_func[1]
		local stream2 = stream_func[2]
		local stream3 = stream_func[3]
		local EndByte = (XoredByte + (stream1+stream2+stream3)) % 256
		result = result .. "\\" .. tostring(EndByte)
	end
	return result
end
function ConstantsEncrypt:Decrypt()
    return [[
local function streamdecrypt(i)
    local r1 = i+i
	local r2 = i*2
	local r3 = r1*4
	return {r1,r2,r3}
end
local function XOR2(str,GlobalXorkey)
	local result = ''
	for index = 1,#str do
		local GetByte = Byte(str,index)
		local streamfunc = streamdecrypt(index)
		local stream1 = streamfunc[1]
		local stream2 = streamfunc[2]
		local stream3 = streamfunc[3]
		local EndByte = (GetByte - (stream1+stream2+stream3)) % NumbeR;
		local XoredByte = Bxor(EndByte,GlobalXorkey)
		result = result .. Char(XoredByte)
	end
	return {streamdecrypt,result}
end

    ]]
end
return ConstantsEncrypt