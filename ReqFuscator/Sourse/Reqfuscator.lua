package.path = "../?.lua;" .. package.path
local lexer = require("lexer")
package.path = "./obfuscator/?.lua;" .. package.path
local Logger = require("Logger")
local ConstantsEncrypt = require("ConstantsEncrypt")
local ControlFlow = require("ControlFlow")
local AntiTamper = require("AntiTamper")
----------------------------------------------
if not arg[2]  then 
    Logger:Error("Output file not found!")
end
if not arg[1]  then 
    Logger:Error("Input file not found!")
end
----------------------------------------------
local InputFile = arg[1]
local OutputFile = arg[2]
local Ifile = io.open(InputFile,"r")
local sourse = Ifile:read("*all")
Ifile:close()
lexer = lexer(sourse)
----------------------------------------------
local WATERMARK = '-- This require protected with ReqFuscator.'

-----------------VMFY-------------------------
local stack = {}
local stack_count = 0
local inParent = false 
local isCalled = true 
local inString = false
for i,temp_1 in pairs(lexer) do
----------------------------------------------
    if  type(temp_1) == "table" then
     for i,value in pairs(temp_1) do
----------------------------------------------
      if type(value) == "table" then
      
          if value["type"] == "ident"  then
               
                table.insert(stack, {value["data"]})
                stack_count = stack_count + 1
            
          elseif value["type"] == "ident" then
                table.insert(stack,{value["data"]})
                stack_count = stack_count + 1

          elseif value["type"] == "ident"  then
           
        
          elseif value["type"] == "symbol" then
             if value["data"] == "(" then
                inParent = true
               elseif value["data"] == ")" then
                inParent = false
             end
           elseif value["type"] == "string_start" then
               inString = true
           elseif value["type"] == "string_end" then
               inString = false
            elseif value["type"] == "string" and inString == true and inParent == true then
               stack[stack_count][2] = value["data"]
            elseif value["type"] == "number" and inParent == true then
               stack[stack_count][2] = value["data"]
       
          end

         end

end
    end
   
end
-----------------MINIFY-------------------------

local renamed = 0 
local function Rename(vcar)
        if "function" == vcar then
            return vcar
        end
	local resual = ""
	resual = resual .. "v" .. tostring(renamed)
    renamed = renamed + 1
	return resual
end
local function t0hex(n)
    local n = tostring(n)
    local hex = string.format("%02X",n)
    return "0x" .. hex 
end

local function LuaMinify(code)
	local saved = {}
	local ok = 0
	code = code:gsub('(["\'])(.-)%1', function(q, s)
		ok = ok + 1
		local value = "STRING_"..ok
		saved[value] = q..s..q
		return value
	end)
	code = code:gsub("%-%-[^\n]*", "")
	code = code:gsub("%-%-%[%[.-%]%]", "")
	local alvar = {}
	code = code:gsub("local ([_%a][_%w]*)", function(name)
		if not alvar[name] then
			alvar[name] = Rename(name)
		end
		return "local " .. alvar[name]
	end)

	code = code:gsub("function%s+([_%a][_%w]*)", function(name)
		if not alvar[name] then
			alvar[name] = Rename(name)
		end
		return "function " .. alvar[name]
	end)
	code = code:gsub("function%s+([_%a][_%w]*)%s*%((.-)%)", function(func, args)
	local argsnew = {}
	for arg in args:gmatch("([_%a][_%w]*)") do
		if not alvar[arg] then
			alvar[arg] = Rename(arg)
		end
		table.insert(argsnew, alvar[arg])
	end
	return "function " .. func .. "(" .. table.concat(argsnew, ",") .. ")"
end)
code = code:gsub("for%s+([_%a][_%w]*)%s*,%s*([_%a][_%w]*)", function(forrard, ind)
    if not alvar[forrard] then
        alvar[forrard] = Rename(forrard)
    end
    if not alvar[ind] then
        alvar[ind] = Rename(ind)
    end
    return "for " .. alvar[forrard] .. "," .. alvar[ind]
end)
code = code:gsub("for%s+([_%a][_%w]*)", function(var)
    if not alvar[var] then
        alvar[var] = Rename(var)
    end
    return "for " .. alvar[var]
end)
code = code:gsub("function%s*%((.-)%)", function(args)
	local neeww = {}
	for arg in args:gmatch("([_%a][_%w]*)") do
		if not alvar[arg] then
			alvar[arg] = Rename(arg)
		end
		table.insert(neeww, alvar[arg])
	end
	return "function(" .. table.concat(neeww, ",") .. ")"
end)
	for oldvar, newvar in pairs(alvar) do
		code = code:gsub("%f[%w]" .. oldvar .. "%f[%W]", newvar)
	end
	code = code:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
	code = code:gsub("%s*([%+%-*/=><%(%)%{%}%[,%;])%s*", "%1")

code = code:gsub("([^%w_])(%d+%.?%d*)", function(pr, num)
    return pr .. t0hex(num)
end)
	for i, v in pairs(saved) do
		code = code:gsub(i, v)
	end

	return code
end

math.randomseed(os.clock() * os.time())
-----------------------------------------------

local vm = "return(function(Getfenv,NumbeR,ReturnTable)\n"
for i,v in pairs(stack) do
    
    if not v[2] then 
        Logger:Error("Require constants not found!")
    end
    Logger:Info("Found require constants " .. tostring(v[2]))
    Logger:Info("Startion encryption...")
    
    local requirexorKey = math.random(1,255)
    local Encrypted = ConstantsEncrypt:Encrypt(tostring(v[1]),requirexorKey)
    Logger:Info("Encrypted require " .. Encrypted)
    local DecryptCode = ConstantsEncrypt:Decrypt()

    local requireConstantsxorKey2 = math.random(20,213)
    local EncryptedConstants = ConstantsEncrypt:Encrypt(tostring(v[2]),requireConstantsxorKey2)
    Logger:Info("Encrypted require constants " .. EncryptedConstants)
     local errorxorKey = math.random(213,255)
    local EncryptedError= ConstantsEncrypt:Encrypt('error',errorxorKey)
    Logger:Info("Encrypted error " .. EncryptedError)

    local Encryptedmessage = ConstantsEncrypt:Encrypt('Tampered Detected!',requireConstantsxorKey2)
    Logger:Info("Encrypted AntiTamper message " .. Encryptedmessage)
    local EncryptedPattern = ConstantsEncrypt:Encrypt([[:(%d+):]],requireConstantsxorKey2)
    Logger:Info("Encrypted Match Pattern " .. EncryptedPattern)
  
    vm = vm .. [[
    local GetFenv =  Getfenv;
    local Bit = bit32;
    local Bxor = Bit.bxor;
    local Char = string.char;
    local Byte = string.byte;
    local ToNumber = tonumber;
    local Insert = table.insert;
    local Pairs = pairs;
    local False = false;
    local Pcall = pcall;
    local Match = string.match;
    local Rotate = Bit.rrotate;
    local RunVm = nil;
    local encrypted_table = {']] .. Encrypted .. [[',']] .. EncryptedConstants .. [[',0,']] .. EncryptedError .. [[',']] .. Encryptedmessage .. [[',print,error,warn,']] .. EncryptedPattern .. [[',require};
    ]]
    vm = vm .. ControlFlow:CFFunction()
    local InCF = [[
]] .. DecryptCode .. [=[
local GetFenvError = GetFenv[XOR2(encrypted_table[4],]=]..errorxorKey..[=[)[ReturnTable]];
local HiddenTamperError = XOR2(encrypted_table[5],]=]..requireConstantsxorKey2..[=[)[ReturnTable];
local HiddenMatchPattern = XOR2(encrypted_table[9],]=]..requireConstantsxorKey2..[=[)[ReturnTable];
local REquire  = XOR2(encrypted_table[1],]=] .. requirexorKey..[=[)[ReturnTable];
local constants = ToNumber(XOR2(encrypted_table[2],]=]..requireConstantsxorKey2..[=[)[ReturnTable]);
]=] .. AntiTamper:Apply() .. [=[
local function saveVmRun(func, argsvm)
    Pcall(function() func(argsvm) end)
    return {}
end
local run = function(argsfunc)
   if argsfunc then
      saveVmRun(GetFenv[REquire], argsfunc)
      
   end
end
run(constants);
    ]=]
    vm = vm .. ControlFlow:GenCFF(InCF)
end
vm = vm .. "end)(getfenv(0),256,2);"

local end_ = vm
local a,b = pcall(function()
    local sdsd = io.open(OutputFile,"w")
sdsd:write(WATERMARK .. "\n" .. LuaMinify(end_))
sdsd:close()
end)

