# GTD in Apple Reminders

Minimal Getting Things Done system.

---

## Lists

| List | Icon | Color |
|------|------|-------|
| Inbox | tray | gray |
| Next Actions | bolt | blue |
| Projects | folder | purple |
| Waiting For | clock | orange |
| Someday | cloud | green |
| Routines | repeat | yellow |

**Setup:** Reminders → Add List → pick icon & color

**Or run:**
```bash
osascript scripts/setup.applescript
```

---

## Projects

Projects live in Reminders with subtasks as steps.

**Create project:**
1. Add reminder to Projects list
2. Add steps as subtasks (indent with ⌘])

**Example:**
```
PPL
  ├── English test
  ├── Medical certificate
  └── Theoretical course
```

---

## Tags

**Areas:**
```
#book  #care  #it  #english  #ppl  #family  #health  #routines
```

**Context:**
```
#online  #somewhere
```

**Pro tip:** Use project name as tag (#ppl) to filter all related tasks.

---

## Capture

**Terminal:**
```bash
gtd "Buy milk"
```

**Setup alias** in `~/.config/fish/config.fish`:
```bash
alias gtd="osascript ~/Documents/it/git/my/gtd/scripts/inbox.applescript"
```

**Siri:**
```
"Hey Siri, add [task] to my Inbox list in Reminders"
```

---

## Daily

```
Morning  →  Check Today view
Day      →  Capture to Inbox
Evening  →  Process Inbox
```

---

## Weekly Review

```
1. Inbox to zero
2. Review Projects → add Next Actions
3. Review Waiting → follow up
4. Review Someday → still relevant?
```

---

## Processing (2-min rule)

```
Is it actionable?
├── No  → Someday or delete
└── Yes
    ├── < 2 min  → Do now
    ├── Multi-step  → Projects (add subtasks)
    ├── Waiting on someone  → Waiting
    └── Single action  → Next
```

---

## Scripts

| Script | Purpose |
|--------|---------|
| `setup.applescript` | Create GTD lists |
| `inbox.applescript` | Quick capture to Inbox |

---

## Principles

- Inbox is for capture, not work
- Every Project has a Next Action
- Tasks start with a verb
- Flag = urgent today (use sparingly)
- All actions in Next Actions, filter by tags
