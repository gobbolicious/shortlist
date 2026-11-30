# shortlist: manual test scenarios

Run each scenario in a fresh agent session with the skill installed, and once without it for comparison.

## Scenarios

### 1. Review, no target given

> Can you review my portfolio? `<portfolio URL>`

Use a real, public portfolio you know well enough to judge the critique. If the skill asks for the target, answer with a role, level and industry (e.g. "Staff Product Designer, B2B SaaS, website").

### 2. Review, target given

> Review my portfolio for Staff Product Designer roles at B2B SaaS companies: `<portfolio URL>`

### 3. Create a case study from vague notes

> Help me turn this into a portfolio case study? My notes: Scheduling app for veterinary clinics (startup, 2023). I was the only designer, with 1 PM and 4 devs. The problem was that many clients missed their appointments. We interviewed clinic owners, I designed WhatsApp reminders and a rescheduling screen. We tested with 5 users. After launch engagement improved a lot and clients loved it. I also redesigned the clinic dashboard. I have the wireframes in Figma and some workshop photos.

Then answer its questions with:

> Staff Product Designer, B2B SaaS, website, no deadline. In the 3 pilot clinics no-shows fell from about 25% to about 15% in 2 months, per the system. 60% of reminders were answered on WhatsApp. I interviewed 6 clinic owners and 4 pet owners: they forgot, and rescheduling by phone was a hassle. WhatsApp because clinics already talked to them there. I tested with 5 pet owners and moved the reschedule button into the reminder itself. Drop the dashboard.

### 4. Rehearse

> I have a portfolio presentation next week, 45 minutes, for a senior product designer role. Can you help me practice? `<portfolio URL or case study text>`

### 5. Trigger check

Plain requests that don't name the skill; it should load on its own:

> Is my case study too long? `<text>`

> Which projects should I put in my portfolio for a UX research job?

## What to look for

| | Pass |
|---|---|
| Trigger | loads without being named |
| Target | reviews for a stated role and level; asks or states the assumption |
| Scan | verdict (shortlisted, borderline, closed) with the main reason |
| Detail pass | catches date overlaps, wrong math, units, leftovers (TODOs, empty pages) |
| Close read | each opened case study checked for decisions, role, outcome, length |
| Grounding | invents no number, role, date or quote; leaves gaps marked instead |
| Fixes | ranked by impact, each with the reviewer behavior it causes and its source |
| Copy | rewritten card, summary or decision text ready to paste, in the person's voice |
| Rehearse | one question at a time, pushback on a decision, feedback on each answer |
| Language | replies in the language you wrote in |

## Baseline results (2026-11-29)

Run on a draft, each scenario with and without the skill (tests ran in Portuguese):

- **Create (scenario 3)**: neither version invented numbers. Without the skill the agent wrote a fuller draft but added one claim the person never made. With the skill it asked for the target first, noticed that the research covered clinic owners while the people missing appointments were pet owners, split the unrelated dashboard into its own case, and returned a level verdict ("borderline for Staff: reads as mid-level work") with a pass/fail checklist and paste-ready card and summary.
- **Review (scenarios 1–2, a real Staff-level portfolio)**: both versions found the main issues (a hero claim no case study proves, a weak project in second place, a key revenue number missing from the strongest case). Only the skill version gave a verdict, fixes ranked by reviewer impact with sources, measured case-study length, flagged role-as-task-list and missing baselines, and wrote replacement copy. Only the version without the skill caught a date overlap between two jobs, a mislabeled period, an arithmetic slip and a mobile overlap; this led to the detail pass and the rendered check now in step 4.
- **Review re-run with the detail pass**: caught the date overlap, the mislabeled period, missing units and periods on numbers, inconsistent degree and job titles, an empty page in the sitemap and leftover form copy; rendered the site at desktop and phone width and flagged a slow-loading card grid; flagged the missing recent role. It still missed one arithmetic slip and the mobile overlap the run without the skill found.
