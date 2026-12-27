// Tables of the appendix may break across pages and use a compact text.
#show figure: set block(breakable: true)
#set par(first-line-indent: 0pt)
#show table: set par(justify: false, leading: 0.65em)
#show table: set text(hyphenate: false)
#show table.cell: set align(left)
// Keep each row on one page.
#set table.cell(breakable: false)

The appendix contains the material of the case study in @case-study: the questionnaire, the scenario of the supervised session, the interview guide, and the codebook of the thematic analysis.

#heading(level: 2, numbering: none)[A.1 Questionnaire]
The tutors filled in the questionnaire online. @app-questionnaire lists its 26 items. The questionnaire showed items 4 and 5 only to tutors who answered item 3 with yes.

#figure(
  table(
    columns: (0.4fr, 4fr, 2.2fr),
    table.header([*No.*], [*Item*], [*Answer*]),
    table.cell(colspan: 3)[*Background*],
    [1], [How much prior experience do you have with Artemis?], [Less than 6 months; 6–12 months; 1–2 years; more than 2 years],
    [2], [Approximately how many presentations did you assess using the new Artemis functionality?], [Number],
    [3], [Have you previously assessed student presentations without the presentation feature in Artemis?], [Yes; no],
    table.cell(colspan: 3)[*Dealing with presentations so far*],
    [4], [Which tools did you previously use to document presentation assessments?], [Paper / handwritten notes; spreadsheet; other (multiple answers)],
    [5], [Compared to the approach I previously used for assessing presentations, the presentation assessment functionality in Artemis improves the assessment process.], [Five-point scale],
    table.cell(colspan: 3)[*System Usability Scale* \ The following statements refer to the presentation assessment feature as you used it in this session (scheduling and assessing the three test presentations). Please answer all statements. If you are unsure, choose the middle option.],
    [6], [I think that I would like to use this system frequently], [Five-point scale],
    [7], [I found the system unnecessarily complex], [Five-point scale],
    [8], [I thought the system was easy to use], [Five-point scale],
    [9], [I think that I would need the support of a technical person to be able to use this system], [Five-point scale],
    [10], [I found the various functions in this system were well integrated], [Five-point scale],
    [11], [I thought there was too much inconsistency in this system], [Five-point scale],
    [12], [I would imagine that most people would learn to use this system very quickly], [Five-point scale],
    [13], [I found the system very cumbersome to use], [Five-point scale],
    [14], [I felt very confident using the system], [Five-point scale],
    [15], [I needed to learn a lot of things before I could get going with this system], [Five-point scale],
    table.cell(colspan: 3)[*Perceived Usefulness* \ The following statements refer to your use of the feature in your tutor groups during the semester.],
    [16], [Using the presentation assessment feature enables me to assess presentations more quickly.], [Five-point scale],
    [17], [Using the presentation assessment feature improves my assessment of presentations.], [Five-point scale],
    [18], [Using the presentation assessment feature increases my productivity when assessing presentations.], [Five-point scale],
    [19], [Using the presentation assessment feature enhances my effectiveness when assessing presentations.], [Five-point scale],
    [20], [Using the presentation assessment feature makes it easier to assess presentations.], [Five-point scale],
    [21], [I find the presentation assessment feature useful for assessing presentations.], [Five-point scale],
    [22], [The presentation assessment feature helped me assess presentations in a structured manner.], [Five-point scale],
    [23], [The presentation assessment workflow fits naturally into Artemis.], [Five-point scale],
    table.cell(colspan: 3)[*Open Questions*],
    [24], [What worked particularly well when using the presentation assessment functionality?], [Free text],
    [25], [Did you encounter any difficulties or confusing parts while using the functionality? If so, please describe them.], [Free text],
    [26], [What would you change or improve about the presentation assessment functionality?], [Free text],
  ),
  caption: [Items of the questionnaire. The five-point scale consists of the answers strongly disagree, disagree, neither agree nor disagree, agree, and strongly agree],
) <app-questionnaire>

#heading(level: 2, numbering: none)[A.2 Scenario of the Supervised Session]
In the supervised session, the tutors took the role of a tutor in the course Introduction to Programming whose student had given three homework presentations. They scheduled and assessed each presentation in Artemis. @app-scenario shows the descriptions that all tutors received.

#figure(
  table(
    columns: (1fr, 1.35fr, 1.2fr, 3.3fr),
    table.header([*Grading method*], [*Presentation task*], [*Schedule*], [*Description of the presentation*]),
    [Pass/fail], [Palindrome Checker], [10:00, English, in person], [The program runs and gives the right results. The student explains the loop without notes. The student answers your question after a short hint.],
    [Score], [Linked List], [10:30, German, online], [Adding and removing elements works. Removing from an empty list crashes the program. The explanation is clear, but one of three questions stays open.],
    [Rubric], [Merge Sort], [11:00, English, in person], [The student explains the recursion correctly, but is vague about why it is faster than bubble sort. Short methods, good names, reasons for choices. The talk is understandable, but the student shows the code first and explains the idea only at the end. The student can only answer simple questions. The student speaks freely and looks at the group, but runs one minute over time.],
  ),
  caption: [Scenario of the supervised session with one presentation for each grading method, in the order in which the tutors assessed them],
) <app-scenario>

For the score method, the maximum was 10 points. @app-rubric shows the rubric of the third presentation task with its five weighted criteria. The rubric originates from the course Introduction to Programming.

#pagebreak()
#figure(
  text(size: 9pt, table(
    columns: (1.1fr, 1fr, 1fr, 1fr, 1.05fr),
    table.header([*Excellent*], [*Good*], [*Satisfactory*], [*Needs Improvement*], [*Poor*]),
    table.cell(colspan: 5)[*Technical Understanding (25%):* Student demonstrates understanding of how the solution works and why specific approaches were chosen. Can reason about algorithmic behavior and alternatives.],
    [Explains all parts of the solution clearly and correctly; demonstrates deep understanding and reasoning.], [Minor gaps; mostly accurate explanations.], [General understanding, but superficial or incomplete reasoning.], [Relies on memorization; lacks insight into how/why the code works.], [Cannot explain the solution or major misunderstandings.],
    table.cell(colspan: 5)[*Code Quality & Structure (15%):* Code is clean, readable, and shows good practices beyond what the autograder enforces. Explains design choices (e.g., variable naming, decomposition).],
    [Code is clean, modular, readable; follows conventions and explains design choices well.], [Minor style issues; mostly structured and clear.], [Some structure, but readability or consistency issues.], [Disorganized or poorly explained code; unclear logic.], [Messy or unexplainable code; no structure or style awareness.],
    table.cell(colspan: 5)[*Presentation Clarity (25%):* The presentation is well-structured and easy to follow. The student explains the logic, challenges, and learning outcomes clearly.],
    [Well-structured, clear, concise; excellent pacing and logical flow.], [Mostly clear with slight inconsistencies or filler content.], [Understandable, but lacks clear structure or focus.], [Hard to follow; unclear flow or explanations.], [Incoherent or incomplete presentation.],
    table.cell(colspan: 5)[*Handling of Questions (20%):* Answers instructor and peer questions confidently and insightfully, showing genuine comprehension.],
    [Answers confidently and insightfully; full grasp of topic.], [Answers most questions correctly with minor hesitation.], [Can answer basic questions, struggles with deeper ones.], [Answers show limited understanding or uncertainty.], [Cannot answer questions meaningfully.],
    table.cell(colspan: 5)[*Communication & Engagement (15%):* Uses slides, diagrams, or live demos effectively. Keeps within time and maintains audience engagement.],
    [Clear voice and terminology, speaks fluently without notes; engaging delivery, well-timed and interesting.], [Generally clear and fluent; minor timing issues; some audience engagement.], [Understandable but limited engagement; relies partly on notes; acceptable timing.], [Weak or unclear delivery; little audience engagement; poor time management.], [Unprepared or disengaged presentation; no effort to connect; major timing problems.],
  )),
  caption: [Rubric of the presentation task "Merge Sort" with the weight, the description, and the rating levels of each criterion],
) <app-rubric>

#pagebreak()
#heading(level: 2, numbering: none)[A.3 Interview Guide]
The interviews followed the guide in @app-interview. At the start of each interview, the interviewee consented to the recording. Interviewees without previous assessments of presentations would have skipped questions 2 to 4.

#figure(
  table(
    columns: (1.15fr, 4.4fr, 0.9fr, 1.9fr),
    table.header([*No.*], [*Question*], [*RQ*], [*Source or purpose*]),
    table.cell(colspan: 4)[*Opening*],
    [1], [Can you describe your overall experience of assessing presentations with the new Artemis presentation assessment feature?], [RQ1, RQ2, RQ3], [Open opening],
    table.cell(colspan: 4)[*Part 1: Regular use during the semester*],
    [2], [How did assessing presentations with Artemis differ from the way you assessed presentations previously?], [RQ2], [@davis:1989:PerceivedUsefulnessPerceived],
    [3], [What aspects of the new workflow did you find particularly beneficial compared with your previous approach? Why?], [RQ2], [@davis:1989:PerceivedUsefulnessPerceived],
    [4], [Were there any aspects that worked better in your previous assessment approach? If so, which ones and why?], [RQ2], [Counterpart to question 3],
    [5], [How did having the presentation assessment integrated directly into Artemis affect your assessment workflow?], [RQ2], [@davis:1989:PerceivedUsefulnessPerceived @boland:2014:ExpertderivedUserNeeds],
    table.cell(colspan: 4)[*Part 2: Semester and session*],
    [6], [Can you describe any situations in which you encountered difficulties, confusion, or unexpected behavior while using the feature?], [RQ3], [@boland:2014:ExpertderivedUserNeeds],
    [Follow-up], [How did the three grading methods work for you, especially the rubric with its criteria, levels, and calculated score?], [RQ1, RQ3], [Experience with the grading methods],
    [7], [Was there anything you wanted to do during an assessment that the feature did not support, or did not support as you expected?], [RQ3], [@boland:2014:ExpertderivedUserNeeds],
    [8], [Were there any parts of the workflow that required unnecessary effort or interrupted your assessment process?], [RQ1, RQ3], [@boland:2014:ExpertderivedUserNeeds],
    [9], [If you could change or add anything to the presentation assessment feature, what would you change and why?], [RQ3], [@boland:2014:ExpertderivedUserNeeds],
    table.cell(colspan: 4)[*Closing*],
    [10], [Is there anything else about your experience with the presentation assessment feature that we have not discussed but that you consider important?], [RQ1, RQ2, RQ3], [Open closing],
    [Follow-up], [Was any statement in the questionnaire unclear or hard to answer?], [–], [Construct validity @runeson:2009:GuidelinesConductingReporting],
  ),
  caption: [Questions of the semi-structured interviews with the research question that each question addresses and its source or purpose],
) <app-interview>

#heading(level: 2, numbering: none)[A.4 Codebook]
@app-codebook lists all 42 codes of the thematic analysis, grouped by theme. The columns Q and I give the number of tutors who mentioned a code in the open answers of the questionnaire (Q, of 13) and in the interviews (I, of 3). The example quotes are verbatim, with omissions and additions in square brackets.

#figure(
  table(
    columns: (1.5fr, 2.3fr, 3fr, 0.4fr, 0.4fr),
    table.header([*Code*], [*Definition*], [*Example quote*], [*Q*], [*I*]),
    table.cell(colspan: 5)[*Ease of Use*],
    [Intuitive interface], [The tutor finds the interface easy to understand and use.], ["The interface was pretty intuitive when I used it both during class and also during the testing phase."], [4], [3],
    [Pass/fail is simple], [The tutor finds the pass/fail grading method easy to apply.], ["the pass-fail method maybe would be a bit intuitive as well, because you only simply have to choose pass whenever there isn't a major problem."], [0], [1],
    [Selecting students is easy], [The tutor finds and selects the presenting student quickly.], ["we have to type in the first three letters and then you see the list of students."], [0], [1],
    table.cell(colspan: 5)[*Integration into Artemis*],
    [Saves time], [The tutor needs less time for an assessment than before.], ["I save a few seconds on each \[presentation\] grading."], [5], [2],
    [Automatic score calculation], [The feature calculates the score from the selected levels.], ["only having to enter the grade and the feedback was nice and with the new feature there is no use of the calculator"], [4], [0],
    [Everything in one place], [The tutor records the assessment directly in Artemis instead of in separate files.], ["I don't have to record the grades elsewhere, like, for example, in a document or save the HTML page as a PDF file."], [1], [3],
    [Comment fields], [The tutor values the fields for comments in the assessment.], ["there are even additional places where I can type in comments."], [1], [2],
    [Assessment itself unchanged], [The feature changes where the tutor records the assessment, but not how the tutor assesses.], ["I wouldn't say the way I assessed them has changed really. \[…\] The only difference is that now I'm doing it on Artemis instead of like another tool"], [1], [1],
    [Fewer errors], [The tutor no longer copies results between tools, so fewer mistakes happen and less checking is needed.], ["without the feature it would be a bit more error prone because you had to open up a different file and insert everything there, copy it correctly, and then insert it into a feature"], [1], [1],
    [Assessment entered after the presentation], [The tutor takes notes elsewhere during the presentation and fills in the assessment later.], ["it's not like I'm using it live as they're presenting, but I'm taking notes and I feel like I have a pretty good memory."], [0], [1],
    [Connected to exercises], [Assessments belong directly to the exercises of the course in Artemis.], ["Directly connected to available exercises"], [1], [0],
    [Exercise and submission not linked], [The dialog does not link to the problem statement, solution, or submission.], ["I would like to be able to open the problem statement of the exercise, clone the solution repo or view the submission of the graded student."], [1], [0],
    [Grades saved reliably], [The assessment is stored in Artemis and does not get lost.], ["having this directly being built into Artemis allows me to enter the grade directly and have it saved to the server so that it won't be lost"], [0], [1],
    [Grading hidden from students], [The tutor can assess without students seeing the grading.], ["I would accidentally even show the grading scheme to students at times because, well, I guess it was just an HTML page."], [0], [1],
    [Previous presentations visible], [The tutor can look up earlier presentations of a student.], ["Checking previous presentations of a student"], [1], [0],
    [Replaces the previous tool], [The feature covers everything the previous tool offered.], ["I think the current Artemis thing replaces the entire page completely."], [0], [1],
    table.cell(colspan: 5)[*Guidance for Grading*],
    [Criteria open to interpretation], [The criteria of the course overlap or leave room for interpretation, so the tutor is unsure how to grade.], ["There have been times where I wasn't sure about what grade to give to someone on specific criteria, but that's unrelated to the feature. It's more about how the course grades the presentation."], [1], [1],
    [Rubric guides the grading], [Criteria and level descriptions make clear which grade to give.], ["if you have a rubric, it's pretty clear and pretty intuitive as to, like, which grade we should give students."], [1], [1],
    [Structured assessment], [The rubric structures the assessment and the feedback.], ["which also enables me to give structured feedback to students."], [2], [0],
    [Unclear how to set a score], [Without criteria, the tutor does not know how many points to give or deduct.], ["for the modes without the criteria. I think it was a bit unclear as to what we had to give students for a grade because, \[…\] different tutors could have different opinions as to how many marks they could deduct."], [1], [1],
    [Adjusting the calculated score], [The tutor wants to change the calculated score by hand.], ["the possibility of tweaking the grade to a score that would not be calculate-able by regular means so the score more accurately reflects the judgement of the tutors"], [1], [0],
    [Choice of grading methods], [The tutor values that the grading method can fit the assignment.], ["I also liked that there were more ways to grade. So, depending on the assignment, you can use a different grading method."], [0], [1],
    [Pass/fail says little], [Pass/fail gives the tutor little guidance and says little about the quality of the presentation.], ["there was maybe a bit of confusion on how to really grade because it was just pass-fail. \[…\] it doesn't tell you a lot about anything of the presentation with just pass-fail."], [0], [1],
    [Unfamiliar terms], [The tutor does not understand terms such as rubric.], ["understanding what's a Rubric, Linked List and Palindrome checker was a bit confusing"], [1], [0],
    table.cell(colspan: 5)[*Design of the User Interface*],
    [Order of rubric levels], [The levels run from highest to lowest, but the tutor expects lowest to highest.], ["I would definitely make it so that it starts from the lowest and then it goes to the highest because that's what I was also used to on the HTML file."], [2], [2],
    [Exercise title missing in the dialog], [The dialog does not show the title of the exercise, so the tutor cannot check whether the entry belongs to the right one.], ["I graded the students for the wrong exercise because the name of the exercise was not given in the modal."], [3], [0],
    [Exercise selection not intuitive], [The tutor has to select the exercise in the overview first, and it is hard to see which one is selected.], ["you have to first select on the left side which exercise you want to put a presentation grade in. And this is probably maybe some of the lesser intuitive parts \[…\] So to first of all find this button took maybe like an extra second."], [1], [1],
    [Multiple presenters unexpected], [The tutor does not expect that one presentation can have several presenters.], ["there's the possibility of entering multiple students for one presentation. \[…\] that's not something that I expected to work"], [1], [1],
    [Scheduling details take extra effort], [Entering date, time, location, or meeting link takes more effort than necessary.], ["would be nice if current time could be set at a push of a button"], [2], [0],
    [Validation message too early], [The dialog marks missing criteria while the tutor is still filling them in.], ["I enter a grade for a specific category, the other categories would light up, like would be highlighted. And, yeah, it would say you have to select all categories, like select the grade for all categories, even though I was just starting"], [1], [1],
    [Dialog too long], [The tutor has to scroll or expand parts of the dialog.], ["if everything would fit into one page so we don't have to scroll, toggle something or similar."], [1], [0],
    [Entries hard to find in the list], [The tutor has trouble finding an entry in the list, for example because it is not sorted by name.], ["the students are not ordered by name or date, and I cannot change the ordering, so I have to manually look him/she up in the list to find my entry."], [1], [0],
    [Field for notes missing], [The dialog has no field for questions and notes during the presentation.], ["I would also need a field where I could write down my questions during the presentation, so that I can ask the student afterwards."], [1], [0],
    [Finding own students in the search], [The search for presenters does not show which students belong to the own tutor group.], ["if you could also see their profile picture, maybe that would help a bit"], [0], [1],
    [Text field too small], [A text field shows only one line, so longer texts are hard to read.], ["it was a single line and it wasn't resizable. So, maybe, yeah, it was a bit hard to see the longer texts"], [0], [1],
    table.cell(colspan: 5)[*Access Rights*],
    [Tutors can edit all assessments], [Tutors can change assessments of other tutors, which could be misused.], ["as a tutor that I could just edit every score of the other presentations. \[…\] I don't think this was really an issue because there was no bad actor."], [2], [1],
    [Own entries cannot be deleted or moved], [Tutors can edit their own entries, but they cannot delete them or move them to another exercise, so they need the instructor for it.], ["It would be nice if I could edit/delete my own entries at least in a time window of e.g. 5 min after I created an entry, so I don't have to contact the head tutor if I immediately find out that I did a mistake."], [2], [0],
    table.cell(colspan: 5)[*Results and Feedback*],
    [Students not informed automatically], [Students do not receive their result automatically, so the tutor has to message them.], ["instead of having the grade directly published to the student, I would still have to message them. I think it would be a good addition if the grade would automatically be notified to the student"], [1], [2],
    [Contribution to course grade unclear], [The tutor does not know how the presentation results become part of the course grade.], ["I'm not really aware of how the presentations in the presentation tab then reaches the grading team to then finalize students grade."], [1], [1],
    [Overview of progress missing], [The tutor lacks an overview of which students of the own group still have to present.], ["I would like different presentation types, like one for Tutorial Exercise Presentations and one for Homework Exercise Presentations, with an overview so I can see who has already taken care of both presentations and who hasn't."], [2], [0],
    [AI summary for students], [The tutor wishes for an automatically generated feedback message for students.], ["maybe summarize the internal feedback and automatically generate some response to a student."], [0], [1],
    [Internal feedback stays private], [Some comments are only for internal use and must not be shown to students.], ["the internal ones might not be disclosed to students or I might not want to disclose what I type into the feedback for the internal editor directly to students."], [0], [1],
  ),
  caption: [Codebook of the thematic analysis with the definition, an example quote, and the number of tutors for each code],
) <app-codebook>
