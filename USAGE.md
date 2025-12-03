# Usage Guide

## qtest - Practice Test Generator

### Basic Usage

```bash
# Generate test for lecture 5
qtest "CSC 225" L5

# Multi-lecture test
qtest "CSC 225" L1,L2,L3

# With scope constraint
qtest "CSC 225" L10 "Only up to lecture slide about red-black trees"
```

### Flags

```bash
-t    Extract text from PDF slides (for large PDFs)
-w    Weakness mode - focus on areas you got wrong in previous tests
-n    Novel questions mode - avoid repeating previous questions
-T    Enable thinking mode (shows Claude's reasoning process)
```

### Examples

Focus on weak areas from previous tests:
```bash
qtest -w "CSC 225" L5
```

Generate new questions not covered in old tests:
```bash
qtest -n "CSC 225" L1,L2,L3
```

Multi-lecture with PDF text extraction:
```bash
qtest -t "CSC 225" L1,L5,L10
```

### How Weakness Mode Works

The `-w` flag analyzes tests in the `Tests/old/` directory:
- Finds questions marked with X (wrong answers)
- Extracts notes from Self-Assessment sections
- Generates new questions targeting those specific topics

Mark wrong answers with X in your test file:
```markdown
3) What is the time complexity of quicksort?
a) O(n log n)
b) O(n²)  X
c) O(n)
```

### Sample Test Matching

Place sample tests in `Tests/Sample Tests/` or reference them in frontmatter:

```yaml
---
sample_test: School/Year 3/CSC 225/Tests/Sample Tests/midterm.pdf
---
```

qtest will analyze the question style, difficulty, and format to generate matching questions.

## qtutor - Socratic Tutor

### Basic Usage

```bash
# General tutoring
qtutor "CSC 225" L5

# With specific focus
qtutor "CSC 225" L5 "Focus on red-black tree rotations"

# Multi-lecture
qtutor "CSC 225" L1,L2,L5
```

### Modes

```bash
-d    Deep dive - harder, more probing questions
-q    Quick mode - 15-20 minute focused session
-r    Review mode - rapid-fire questions
-i    Interview mode - technical interview prep
-x    Extension mode - real-world applications (requires profile)
-w    Weakness-focused - target areas from previous tests
```

### Session Commands

While in a tutoring session:

```
/hint      Get a small hint
/explain   Get direct explanation (breaks Socratic mode)
/skip      Move to next concept
/summary   Summarize what's been covered
/done      End session
```

### Extension Mode

Build a learning profile from your Obsidian vault:

```bash
qtutor-build-profile
```

This analyzes your permanent notes and creates a personalized profile at `~/.qtutor-profile.json`.

Then use extension mode:
```bash
qtutor -x "CSC 225" L5
```

Extension mode asks questions that:
- Connect to your thinking frameworks
- Bridge course material to your interests
- Apply concepts to real-world scenarios you care about

### Examples

Deep dive with weakness focus:
```bash
qtutor -d -w "CSC 225" L10
```

Quick review before exam:
```bash
qtutor -q "CSC 225" L1,L2,L3,L4,L5
```

Interview prep:
```bash
qtutor -i "CSC 225" L15  # Will ask algorithm design and complexity questions
```

### Progress Tracking

qtutor saves session data to lecture frontmatter:

```yaml
---
tutoring_sessions:
  - date: 2025-11-15
    topic: Red-black trees
    mastery: confident
---
```

## qtest-interactive

Interactive builder using fzf for visual selection:

```bash
qtest-interactive
```

Guides you through:
1. Flag selection
2. Course selection
3. Lecture selection (multi-select with TAB)
4. Optional scope constraint

## Directory Structure

Expected Obsidian vault structure:

```
Documents/Main/
└── School/
    └── Year 3/
        └── CSC 225/
            ├── L1 - Permutations.md
            ├── L2 - Combinatorics.md
            ├── Slides/
            │   ├── 01-permutations.pdf
            │   └── 02-combinatorics.pdf
            └── Tests/
                ├── Test - L1 - Permutations.md
                ├── Test - L2 - Combinatorics.md
                ├── old/
                │   ├── Test - L1 - Permutations_2025-11-01.md
                │   └── Test - L1 - Permutations_2025-11-10.md
                └── Sample Tests/
                    └── midterm-sample.pdf
```

## Tips

1. **Add slides to frontmatter** for comprehensive test coverage:
   ```yaml
   ---
   slides: School/Year 3/CSC 225/Slides/10-red-black.pdf
   ---
   ```

2. **Save old tests** to build a question history for `-n` and `-w` modes

3. **Use sample tests** to match your professor's question style

4. **Build a learning profile** for personalized extension questions

5. **Track your progress** in lecture frontmatter using qtutor sessions

6. **Combine flags** for powerful workflows:
   ```bash
   qtest -w -n "CSC 225" L10  # New questions on weak areas
   ```
