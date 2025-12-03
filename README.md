# Obsidian Study Tools

Bash scripts for generating AI assisted course slide-based practice tests. Built for students who use Obsidian for course notes and want automated study tools.

## What's included

**qtest** - Practice test generator
- Generates 10-15 questions from lecture notes and PDF slides
- Challenges you with multiple question types (MC, T/F, short answer, scenarios)
- Can focus on weak areas from previous tests with `-w` flag
- Avoids repeating questions with `-n` flag
- Multi-lecture support for comprehensive tests

**qtutor** - Socratic tutor
- Interactive tutoring using the Socratic method
- Multiple modes: deep dive, quick review, interview prep
- Personalized questions based on your Obsidian vault
- Saves session transcripts
- Tracks progress in lecture frontmatter

**qtest-interactive** - Interactive qtest builder (requires fzf)
- Fastest, most efficient way to run qtest.

**qtutor-build-profile** - Builds learning profile from your vault for personalized experience

## Requirements

- Bash
- [Claude Code CLI](https://claude.com/claude-code)
- Obsidian vault with lecture notes
- `pdftotext` (for PDF slide extraction)
- `fzf` (optional, for qtest-interactive)

## Installation

```bash
git clone https://github.com/rstolberg/obsidian-study-tools.git
cd obsidian-study-tools
./install.sh
```

The install script will:
- Copy scripts to `~/bin/` (or a directory of your choice)
- Make them executable
- Update your PATH if needed

## Setup

Edit the configuration in each script to match your vault structure:

```bash
# Default paths (edit if your vault is elsewhere)
VAULT_PATH="$HOME/Documents/Main"
SCHOOL_PATH="$VAULT_PATH/School/Year 3"
```

Your Obsidian vault should follow this structure:

```
Documents/Main/
└── School/
    └── Year 3/
        └── CSC 225/
            ├── L1 - Topic.md
            ├── L2 - Topic.md
            ├── Slides/
            │   └── lecture1.pdf
            └── Tests/
                ├── Test - L1 - Topic.md
                └── old/
```

## Quick Start

Generate a practice test:
```bash
qtest "CSC 225" L5
```

Generate a practice test but adhering to x criteria (optional parameter)
```bash
qtest "CSC 225" L5 "Only up to page 26 in the slides"
```

Start a tutoring session:
```bash
qtutor "CSC 225" L5
```

Multi-lecture test with weakness focus:
```bash
qtest -w "CSC 225" L1,L2,L3
```

Build personalized learning profile:
```bash
qtutor-build-profile
qtutor -x "CSC 225" L5  # Extension mode with personalization
```

## Lecture Frontmatter

Add metadata to your lecture notes for better integration:

```yaml
---
subject: Red-Black Trees
class: CSC 225
slides: School/Year 3/CSC 225/Slides/10-red-black.pdf
sample_test: School/Year 3/CSC 225/Tests/Sample Tests/midterm.pdf
---
```

qtest will automatically:
- Include slides when generating questions
- Match question style from sample tests
- Track study progress

## How it works

Both tools use the Claude Code CLI to process your notes:

1. Script reads lecture notes and slides
2. Constructs a prompt with instructions
3. Pipes to `claude` CLI with `--permission-mode bypassPermissions`
4. Claude generates questions/tutoring content
5. Updates test files or saves transcripts

The weakness analysis (`-w`) parses old tests for X-marked wrong answers and self-assessment notes to focus on areas you struggled with.

## Examples

See the `examples/` directory for sample lecture notes and generated tests.

## License

MIT
