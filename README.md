# shortlist

**Read your portfolio the way a hiring manager does, before one does.**

Project page: **https://shortlist.caiogobbo.com**

An agent skill for UX, product design and UX research portfolios. shortlist reviews a portfolio the way reviewers actually read it (a quick scan, then a close read), helps you write case studies from your project notes without inventing results, and rehearses the portfolio interview with the questions reviewers ask.

## Install

### Claude Code

```sh
git clone https://github.com/gobbolicious/shortlist.git ~/.claude/skills/shortlist
```

For a single project, clone into `.claude/skills/shortlist` inside that project instead. The skill loads on its own when you ask about a portfolio or case study; you can also call it with `/shortlist`.

### Other agents with skill support

Point the agent at this folder: `SKILL.md` is the entry point and loads the files in `references/` when it needs them.

### Chat assistants without skills (ChatGPT, Gemini, Perplexity…)

Use [`dist/shortlist-prompt.md`](dist/shortlist-prompt.md), the whole skill in one file:

- **One conversation:** attach the file and start with *"Follow the attached shortlist instructions for this conversation."*, then share your portfolio or notes.
- **Reusable assistant:** add the file as knowledge to a ChatGPT project or custom GPT, a Gemini Gem or a Perplexity Space, with the same sentence as its instructions.

## Use

| You want to… | Say something like |
|---|---|
| review a portfolio | "Review my portfolio for senior product designer roles: `<link>`" |
| fix a case study | "Is this case study too long? `<text>`" |
| write a case study | "Help me turn these notes into a case study: `<notes>`" |
| pick projects | "Which projects should I show for a UX research job?" |
| practice | "I have a 45-minute portfolio presentation next week. Help me practice." |

It reviews for a specific role and level, so expect a question about the job you're aiming for. Say "go ahead" to skip questions; it will state its assumptions.

**Modes:** review (scan, detail pass, close read), create (target, choose projects, write the case study) and rehearse (plan the walkthrough, answer reviewer questions under pushback).

## Where the advice comes from

The checklists are built on a survey of hiring decision-makers and on guidance from people who hire designers, credited in [`references/sources.md`](references/sources.md):

- UXfolio, *State of UX Portfolios 2026* (100+ design leads, directors and hiring managers)
- Nielsen Norman Group: *5 Steps to Creating a UX-Design Portfolio*, *Portfolios for UX Researchers* and the *User Experience Careers* report
- Articles by designers who hire: Garron Engstrom (Design at Meta), Tobias van Schneider (Semplice), Sindhu Narasimhan

Every line of the skill is an original synthesis; numbers are cited with their source; no copyrighted text or images are reproduced. Not affiliated with or endorsed by any of the sources.

## Tests

[`tests/README.md`](tests/README.md) holds the scenarios used to compare runs with and without the skill, a pass checklist and the baseline results.

## License

Public domain: Caio Gobbo has dedicated this work to the public domain under [CC0 1.0](LICENSE). Use, change and share it for any purpose, no credit required.

## Editing

After changing `SKILL.md` or any file in `references/`, regenerate the single-file edition with `./scripts/build-prompt.sh`.
