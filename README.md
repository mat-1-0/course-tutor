# course-tutor

An AI tutor skill that teaches you any subject from your own course notes. Give it your notes
(PDFs, slides, Markdown, scans), and it builds a lesson plan from them, then teaches one idea at a
time, textbook-style: short sections, each with a diagram and a loop of questions you have to
answer, guided re-derivations of the key results, and spaced practice quizzes. It keeps a small progress record per subject, so
each session picks up where the last one stopped.

A second skill, `course-tutor-exam-prep`, drills you for exams on a topic: rounds of exam-style
problems from your notes and problem sheets (answer in text or with a photo of your working), a
review of what was right and wrong, then another round built from your mistakes.

Each skill is a single `SKILL.md` in the open Agent Skills format, so it works in Claude (claude.ai,
desktop, Claude Code), OpenAI Codex and Google Antigravity, and its text works as instructions in
any chat app, including Gemini.

## How a course runs

1. **First session:** it skims your notes, asks your goal (an exam, understanding, problem sets)
   and how far along you are, and writes `CURRICULUM.md`: lessons in dependency order, each with
   its note pages, outcomes and the derivations worth working out yourself.
2. **Lessons:** a few questions that only find out what you already understand (no teaching
   yet), then a short plan, condensed before you see it, with nice-to-know parts marked optional.
   Every section runs the same cycle: you make a prediction, the theory follows (why the idea is
   needed, the idea, a diagram, a worked example), then questions one at a time. Get one wrong and
   you get a short bit of theory aimed at what you missed and the same question again, then one
   new question to check it stuck. Answers are marked on the idea, not the wording, and earlier
   ideas come back without warning. A progress map tracks each idea from
   0 (new) to 5 (could teach it), and a lesson closes only when every idea is at 4.
   Say "show progress", "harder", "easier", "just tell me" or "save state" at any time.
3. **Re-derive mode:** for a key result it states the problem, not the answer, and lets you
   derive it step by step, adding the assumption you missed or narrowing to two or three moves
   when you are stuck.
4. **Practice:** short quizzes on what is due, with gaps that double each time you get an idea
   right (2, 4, 8, 16, 30 days). Nothing counts as solid until you recall it cleanly days later.
5. **Exam prep** (`course-tutor-exam-prep`): pick a topic and a round length; problems come one at
   a time with no hints, then each answer gets marks, the first wrong step and its error type, a
   question to fix it yourself, and the worked solution, plus a map of your sub-topics. Optional focus mode builds the next rounds
   mostly from your weakest sub-topics.

It helps rather than replaces: it asks for your attempt before explaining, never does graded work
(it works a parallel problem instead), and ends each lesson with something to do in your actual
course.

Your notes come first: it follows their notation and cites the page for each point. It may add
standard material the notes skip, always marked **Beyond the notes**.

One folder per subject (default `courses/<subject>/`). You fill `notes/`, `problems/` (problem
sheets, past papers, solutions) and `answers/` (photos of your drill answers). The tutor writes
only `tutor/`: `CURRICULUM.md`, `knowledge.md` (what you hold and when it is due), `sessions.md`
(one line per session) and `drill-log.md` (every exam-prep problem and how it went).

## Install

**Claude (claude.ai, desktop app):** zip each skill folder (`course-tutor`, `course-tutor-exam-prep`)
and upload it under Settings, Capabilities, Skills. Then say "tutor me on <subject> from these
notes" or "exam prep on <topic>".

**Claude Code:** copy both folders to `~/.claude/skills/`.

**Codex (CLI, IDE, app):**

```powershell
# Windows
git clone https://github.com/mat-1-0/course-tutor; powershell -ExecutionPolicy Bypass -File course-tutor\install.ps1
```

```bash
# macOS / Linux
git clone https://github.com/mat-1-0/course-tutor && sh course-tutor/install.sh
```

This copies both skills to `~/.agents/skills/`, the user-level folder Codex reads.
Restart Codex and call them with `$course-tutor` or `$course-tutor-exam-prep`.

**Gemini:**

* *Antigravity (IDE, CLI):* run the installer above with `-Gemini` (Windows) or `--gemini`
  (macOS / Linux), e.g. `sh course-tutor/install.sh --gemini`. It copies both skills to
  `~/.gemini/config/skills/` (every Antigravity product) and `~/.gemini/antigravity-cli/skills/`
  (the CLI).
* *Gemini app (web, phone):* open Customize, then Skills, and create one skill for each folder,
  pasting its `SKILL.md` as the instructions. The app can't reach your computer, so attach your
  notes and progress files in each chat and save the updated files it hands back.

**Any other chat app:** paste a skill's `SKILL.md` into a project's instructions, and attach your
notes and progress files in each chat.

## Credits

The re-derive mode is adapted from [Rederive](https://github.com/EricJujianZou/rederive) (MIT).
The question loops, progress levels and commands are adapted from Jane Street's
[socratic-tutor](https://github.com/janestreet/agent_skills) skill (MIT).
