local Logger = {}
function Logger:Info(str)
    return print('[REQFUSCATOR]:'..str)
end
function Logger:Error(str)
    return error('[ERROR]:'..str,0)
end
return Logger