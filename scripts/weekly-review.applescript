-- Weekly Review stats
-- Run: osascript weekly-review.applescript

tell application "Reminders"
	set inboxCount to count of (reminders of list "Inbox" whose completed is false)
	set nextCount to count of (reminders of list "Next" whose completed is false)
	set waitingCount to count of (reminders of list "Waiting" whose completed is false)
	set projectsCount to count of (reminders of list "Projects" whose completed is false)
	set somedayCount to count of (reminders of list "Someday" whose completed is false)

	display dialog "Weekly Review" & return & return & ¬
		"Inbox: " & inboxCount & return & ¬
		"Next: " & nextCount & return & ¬
		"Projects: " & projectsCount & return & ¬
		"Waiting: " & waitingCount & return & ¬
		"Someday: " & somedayCount ¬
		with title "GTD" buttons {"Open Reminders", "OK"} default button "OK"

	if button returned of result is "Open Reminders" then
		activate
	end if
end tell
