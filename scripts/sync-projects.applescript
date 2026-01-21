-- Sync projects from projects.txt
-- Run: osascript scripts/sync-projects.applescript

set projectsFile to "/Users/tanya/Documents/it/git/my/gtd/projects.txt"

set fileContent to do shell script "cat " & quoted form of projectsFile
set allLines to paragraphs of fileContent

set projectList to {}
set currentProject to ""
set currentSteps to ""

repeat with aLine in allLines
	set lineText to aLine as text

	if lineText is "" then
		if currentProject is not "" then
			set end of projectList to {projName:currentProject, projSteps:currentSteps}
			set currentProject to ""
			set currentSteps to ""
		end if
	else if lineText starts with "  - " then
		set stepText to text 5 thru -1 of lineText
		if currentSteps is "" then
			set currentSteps to "• " & stepText
		else
			set currentSteps to currentSteps & return & "• " & stepText
		end if
	else
		if currentProject is not "" then
			set end of projectList to {projName:currentProject, projSteps:currentSteps}
		end if
		set currentProject to lineText
		set currentSteps to ""
	end if
end repeat

if currentProject is not "" then
	set end of projectList to {projName:currentProject, projSteps:currentSteps}
end if

tell application "Reminders"
	tell list "Projects"
		repeat with proj in projectList
			set pName to projName of proj
			set pSteps to projSteps of proj

			if not (exists (reminders whose name is pName)) then
				if pSteps is "" then
					make new reminder with properties {name:pName}
				else
					make new reminder with properties {name:pName, body:pSteps}
				end if
				log "Created: " & pName
			else
				set existingReminder to (first reminder whose name is pName)
				if pSteps is not "" then
					set body of existingReminder to pSteps
					log "Updated: " & pName
				end if
			end if
		end repeat
	end tell

	display notification "Projects synced" with title "GTD"
end tell
