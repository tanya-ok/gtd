-- Initial GTD Setup: creates lists only (run once)
-- Run: osascript scripts/setup.applescript

tell application "Reminders"
	set gtdLists to {"Inbox", "Next Actions", "Projects", "Waiting For", "Someday", "Routines"}

	repeat with listName in gtdLists
		if not (exists list listName) then
			make new list with properties {name:listName}
			log "Created list: " & listName
		else
			log "Exists: " & listName
		end if
	end repeat

	display notification "GTD lists ready" with title "Reminders"
end tell
