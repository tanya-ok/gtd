-- Quick capture to Inbox (CLI version)
-- Run: osascript inbox.applescript "task name"

on run argv
	if (count of argv) > 0 then
		set taskName to item 1 of argv
		tell application "Reminders"
			tell list "Inbox"
				make new reminder with properties {name:taskName}
			end tell
		end tell
		log "Added: " & taskName
	else
		log "Usage: osascript inbox.applescript \"task name\""
	end if
end run
