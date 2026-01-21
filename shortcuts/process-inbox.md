# Process Inbox Shortcut

Review and sort Inbox tasks.

## Setup

1. Open **Shortcuts** app
2. Tap **+** → New Shortcut
3. Add actions:

```
[Find Reminders]
  List: Inbox
  Filter: Is Not Completed

[Repeat with Each]

  [Show Alert]
    Title: [Repeat Item]
    Message: "Where does this go?"

  [Choose from Menu]
    Options:
      - Next
      - Projects
      - Waiting
      - Someday
      - Done
      - Skip

  [If "Next"]
    [Add New Reminder] List: Next, Title: [Repeat Item]
    [Remove Reminder] [Repeat Item]

  [If "Projects"]
    [Add New Reminder] List: Projects, Title: [Repeat Item]
    [Remove Reminder] [Repeat Item]

  [If "Waiting"]
    [Add New Reminder] List: Waiting, Title: [Repeat Item]
    [Remove Reminder] [Repeat Item]

  [If "Someday"]
    [Add New Reminder] List: Someday, Title: [Repeat Item]
    [Remove Reminder] [Repeat Item]

  [If "Done"]
    [Remove Reminder] [Repeat Item]

[End Repeat]

[Show Notification] "Inbox processed"
```

## Usage

Run during evening review to clear Inbox.
