/* Minstall.cmd */

mmbase = value('MMBASE',,'OS2ENVIRONMENT');
mm = strip(mmbase, 'T', ';') 
queryResult = stream("cfg_inst.cmd", 'C', 'QUERY EXISTS')
if queryResult \== '' then 
    call directory '..'
else 
    call directory '..\timidity'
queryResult = stream('timidity.rsp', 'C', 'QUERY EXISTS')
if queryResult \== '' then do   
    'unlock ' mm'\dll\timidity.dll'
end    
    'minstall /R:Timidity.rsp /L:minstall.log'
call directory '..\mmioMP3'
queryResult = stream('mmioMP3.rsp', 'C', 'QUERY EXISTS')
if queryResult \== '' then do   
    'unlock ' mm'\dll\mmioMP3.dll'
end    
    'minstall /R:mmioMP3.rsp /L:minstall.log'
call directory '..\mmioFlac'
queryResult = stream('mmioFlac.rsp', 'C', 'QUERY EXISTS')
if queryResult \== '' then do   
    'unlock ' mm'\dll\mmioFlac.dll' 
end   
    'minstall /R:mmioFlac.rsp /L:minstall.log'
call directory '..\mmiovorbis'
queryResult = stream('mmiovorbis.rsp', 'C', 'QUERY EXISTS')
if queryResult \== '' then do   
    'unlock ' mm'\dll\mmiovorb.dll'
end
    'minstall /R:mmiovorbis.rsp /L:minstall.log'
