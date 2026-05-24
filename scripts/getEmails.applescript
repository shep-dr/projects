tell application "Mail"
  set output to ""
  set msgs to messages of inbox
  set msgCount to count of msgs
  
  if msgCount > 0 then
    set maxCount to 20
    if msgCount < maxCount then set maxCount to msgCount
    
    repeat with i from 1 to maxCount
      set msg to item i of msgs
      set mid to id of msg
      set snd to sender of msg
      set subj to subject of msg
      set dt to (date received of msg) as text
      
      set output to output & mid & "|" & snd & "|" & subj & "|" & dt & linefeed
    end repeat
  end if
  
  return output
end tell
