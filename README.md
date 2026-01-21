# GTD in Apple Reminders

Minimal Getting Things Done system.

---

## Lists

| List | Icon | Color |
|------|------|-------|
| Inbox | tray | gray |
| Next | bolt | blue |
| Projects | folder | purple |
| Waiting | clock | orange |
| Someday | cloud | green |
| Routines | repeat | yellow |

**Setup:** Reminders → Add List → pick icon & color

**Or run:**
```bash
osascript scripts/setup.applescript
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

---

## Projects

Stored in `projects.txt` (gitignored). Format:

```
Project Name
  - Step 1
  - Step 2

Another Project
  - Step A
```

**Example:**
```
PPL
  - English test
  - Medical certificate
  - Theoretical course
```

**Sync to Reminders:**
```bash
osascript scripts/setup.applescript
```

Steps are added as notes in the reminder body.

---

## Capture

**Terminal (with alias):**
```bash
gtd "Buy milk"
```

Add to `~/.config/fish/config.fish`:
```bash
alias gtd="osascript ~/scripts/inbox.applescript"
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
    ├── Multi-step  → Projects
    ├── Waiting on someone  → Waiting
    └── Single action  → Next
```

---

## Principles

- Inbox is for capture, not work
- Every Project has a Next Action
- Tasks start with a verb
- Flag = urgent today (use sparingly)
