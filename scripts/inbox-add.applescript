-- Quick capture to Inbox
-- Run: osascript inbox-add.applescript

set taskName to text returned of (display dialog "Task:" default answer "" with title "GTD Inbox")

if taskName is not "" then
	tell application "Reminders"
		tell list "Inbox"
			make new reminder with properties {name:taskName}
		end tell
	end tell
	display notification taskName with title "Added to Inbox"
end if
