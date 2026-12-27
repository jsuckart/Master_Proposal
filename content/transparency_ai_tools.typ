#import "/utils/todo.typ": TODO
// The template sets the alphanumeric citation style only after the front matter.
#set cite(style: "alphanumeric")

#TODO[Before submission: update the end dates, and review the whole statement against GUIDELINES A1–A7.]

I used the generative AI tools in the following table while preparing this thesis. The levels follow the six-level taxonomy of generative AI use in student writing by Uçan and Demirel Uçan @ucan:2026:GenerativeAIStudent, and "n/a" marks a use that contributed no text to the thesis.

#block[
#set text(size: 9pt)
#set par(justify: false, leading: 0.6em)
#table(
  columns: (1.3fr, 1.5fr, 1.2fr, 0.6fr, 2.4fr, 1.2fr),
  align: left + top,
  [*Tool*], [*Model / version*], [*Date(s)*], [*Level*], [*Purpose*], [*Scope*],
  [Claude Code (Anthropic)], [Claude Opus 5.5 and 5.6], [2026-11-16 – 2026-12], [4], [Initial drafts, German translation of the abstract, literature search, diagram code, checks against the writing guidelines of the chair; for the case study: suggestions for the study material, script for the statistics and charts, initial codes and themes], [Abstract, all chapters, appendix],
  [aTrain (University of Graz)], [Version 1.5.0, Whisper large-v3-turbo], [2026-12-25], [n/a], [Transcription of the interviews], [@case-study[Chapter]],
  [ChatGPT (OpenAI)], [Exact version no longer visible], [2026-05 – 2026-12], [4], [Initial drafts of the proposal, from which @introduction[Chapter] adopts text; ideas for the design of the case study], [@introduction[Chapter] and @case-study[Chapter]],
  [ChatGPT, Codex (OpenAI); Claude Code (Anthropic)], [ChatGPT and Codex: exact version no longer visible, Codex initially GPT-5; Claude Opus 5, 5.5, and 5.6], [OpenAI: 2026-06 – 2026-10; Anthropic: 2026-10 – 2026-12], [n/a], [Code generation, debugging, tests], [Presentation assessment feature in Artemis],
)
]

I wrote this thesis with Claude Code and, for the proposal, with ChatGPT as assistants. I defined the structure, the requirements, the design decisions, and the method of the case study, and the tools drafted text from these specifications. I revised the drafts, rewrote parts of them, and decided which sources the thesis cites. Claude Code also generated the code of the diagrams from my specifications, and ChatGPT provided initial ideas for the design of the case study, which I developed further.

For the case study, Claude Code suggested wording for the questionnaire, the interview guide, and the scenario of the session, and it generated the script that calculates the statistics and charts. I transcribed the interviews with aTrain. Claude Code then proposed the codes and themes for the open answers and the transcripts. I reviewed all proposals and renamed, removed, and reassigned codes.

I implemented the presentation assessment feature in Artemis with ChatGPT and Codex and, from mid-October 2026, with Claude Code, which generated large parts of the code. I reviewed and revised the generated code, and the maintainers of Artemis reviewed the changes before they were merged into the platform.

I carefully checked all texts that I created with these tools to ensure that they are correct and make sense. I checked every statement about the presentation assessment feature against the source code of Artemis and compared the diagrams with the code. I read the cited sources and checked the statements that rely on them against the original publications. I gave Claude Code the questionnaire responses and the interview transcripts, which did not contain the names of the participants. I remain fully responsible for the submitted work.
