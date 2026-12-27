#import "/utils/todo.typ": TODO
#import "/utils/titled.typ": titled, blank-line

= Case Study <case-study>
This chapter presents the case study in which tutors of the course Introduction to Programming used the presentation assessment feature in the winter semester 2026/27. It first describes the design of the case study and derives its objectives from the research questions in @introduction. It then reports the results, interprets them as findings, and discusses them. The chapter closes with the limitations of the case study.

== Design
The case study addresses the three research questions from @introduction. It follows the guidelines for case study research in software engineering by Runeson and Höst, who describe a case study as an empirical method that investigates a contemporary phenomenon in its context @runeson:2009:GuidelinesConductingReporting. In this case study, the phenomenon is the assessment of presentations with the presentation assessment feature, and the context is a university course in which tutors assess the presentations of students. The research questions ask both for ratings and for experiences, so the case study combines a questionnaire with semi-structured interviews. This methodological triangulation lets the interviews explain the ratings of the questionnaire and reveals issues and needs that a questionnaire alone does not capture @runeson:2009:GuidelinesConductingReporting @boland:2014:ExpertderivedUserNeeds.

=== Setting and Participants
The case study takes place in the course Introduction to Programming at the Technical University of Munich in the winter semester 2026/27. In the tutor groups of the course, students present exercises that they solved at home beforehand. The tutors of the course assess these presentations with the presentation assessment feature. From the start of the semester, they used a version of the feature without grading methods. The version with the three grading methods pass/fail, score, and rubric has been available since the end of November 2026.

The participants are tutors of the course who assessed presentations with the feature. Thirteen tutors took part in the case study. Participation was voluntary, and the tutors gave their consent before the questionnaire and the interview.

=== Procedure
The case study consists of two parts. In the first part, the tutors used the feature in their regular work during the semester: they scheduled the presentations of the students in their tutor groups and assessed them. This part captures the use of the feature in its actual context, which a task-based session cannot reproduce @boland:2014:ExpertderivedUserNeeds. However, the tutors worked with different versions of the feature and used the grading methods for only a short time, so their experiences from this part are hard to compare.

The second part was therefore a supervised session on 16 December 2026 with the current version of the feature. The results of the case study refer to the versions of the feature that the tutors used up to this session. The development continued afterwards, and @discussion describes which of the reported issues the author has addressed since then.

Before the session, the author created three presentation tasks in a test course, one for each grading method. In the session, each tutor scheduled and assessed one presentation for each of the three presentation tasks on their own. A written scenario described the three presentations, so all tutors assessed the same performance. The tutors worked on the presentation tasks in a fixed order of increasing complexity: pass/fail, score, and rubric. Usability ratings after a time-restricted test in a lab can be similar to those after six months of use @boyd:2019:HowPeopleJudge, so the session complements the regular use with comparable conditions for all tutors.

Directly after the tasks, each tutor filled in the questionnaire on their own, before any discussion in the group @brooke:1996:SUSQuickDirty. In the days after the session, three tutors who volunteered took part in an individual interview.

=== Instruments
The case study uses two instruments: an online questionnaire and a semi-structured interview. The appendix contains both.

#titled[Questionnaire.] The questionnaire consists of 26 items in four parts. The first part asks for the background of the tutors: their experience with Artemis, the number of presentations they assessed with the feature, and whether they assessed presentations before. Tutors with previous assessments without the feature state which tools they used and rate whether the feature improves the assessment compared with their previous approach. Prior experience with a product leads to higher usability ratings, so the background helps to interpret the ratings @mclellan:2012:EffectExperienceSystem.

The second part is the System Usability Scale (SUS) for RQ1 @brooke:1996:SUSQuickDirty. Its ten statements alternate between positive and negative wording, and the tutors rate them on a five-point scale from strongly disagree to strongly agree. The answers result in a score between 0 and 100. The SUS is short, freely available, and reliable @brooke:1996:SUSQuickDirty, and published scores allow comparisons: Bangor et al. relate SUS scores to adjective ratings such as good or excellent @bangor:2009:DeterminingWhatIndividual, and Vlachogianni and Tselios report a mean score of 66.25 for learning management systems and similar internet platforms @vlachogianni:2022:PerceivedUsabilityEvaluation. A note above the statements specifies that they refer to the feature as the tutors used it in the session.

The third part addresses the perceived usefulness for RQ2. It builds on perceived usefulness as @usability defines it @davis:1989:PerceivedUsefulnessPerceived. The case study aims to understand the perceived usefulness rather than to predict the acceptance of the feature, so it uses only the perceived usefulness scale of Davis and not his full model.

Six statements adapt the items of this scale to the assessment of presentations, for example whether the feature enables tutors to assess presentations more quickly. Two further statements ask whether the feature helped to assess in a structured manner and whether the workflow fits naturally into Artemis. Instead of the original seven-point scale, the tutors rate all statements on the same five-point scale as the SUS. A single scale keeps the questionnaire consistent and easier to answer. The adapted ratings are therefore not directly comparable with studies that use the original scale, which the case study does not attempt. A note specifies that these statements refer to the regular use during the semester. The fourth part consists of three open questions for RQ3: what worked particularly well, which difficulties or confusing parts the tutors encountered, and what they would change or improve.

#titled[Interview.] The interview is semi-structured: it follows planned questions, but the course of the conversation decides their order and allows follow-up questions @runeson:2009:GuidelinesConductingReporting. Ten questions guide the interview. An open first question asks for the overall experience, and an open last question asks for further aspects. Four questions address RQ2 and compare the assessment with the feature to previous practices, including advantages, disadvantages, and the integration into Artemis. Four questions address RQ3 and ask for difficulties, missing functionality, unnecessary effort, and desired changes. Such questions bring up needs and wishes of the users that a questionnaire does not capture @boland:2014:ExpertderivedUserNeeds. The question on unnecessary effort also informs RQ1. Follow-up questions address the three grading methods and whether any statement in the questionnaire was unclear.

=== Data Analysis
The analysis treats the ratings of the questionnaire separately from the open answers and the interviews and then relates the results of both to each other.

#titled[Questionnaire.] For each tutor, the answers to the SUS result in one score. The contribution of each positively worded statement is its scale position minus one, and the contribution of each negatively worded statement is five minus its scale position. The sum of all contributions multiplied by 2.5 gives a score between 0 and 100 @brooke:1996:SUSQuickDirty. The scores of single statements are not meaningful on their own @brooke:1996:SUSQuickDirty, so the analysis reports only the overall score. The mean, standard deviation, minimum, and maximum summarize the scores of all tutors. The analysis places the mean on the adjective scale of Bangor et al. @bangor:2009:DeterminingWhatIndividual and compares it with the mean score for learning management systems and similar internet platforms @vlachogianni:2022:PerceivedUsabilityEvaluation.

For the usefulness statements and the background questions, the analysis reports the distribution of the answers and the median of each statement. The analysis uses only descriptive statistics, as the small number of tutors does not allow meaningful tests for statistical significance.

#titled[Open Answers and Interviews.] The author recorded and transcribed the interviews with the consent of the interviewees. The author analyzed the open answers and the interview transcripts with thematic analysis, a method for identifying, analyzing, and reporting patterns in qualitative data @braun:2006:UsingThematicAnalysis. The analysis follows its six phases: familiarizing with the data, generating initial codes, searching for themes, reviewing themes, defining and naming themes, and producing the report. The coding is inductive: the codes emerge from the data instead of from a predefined coding frame @braun:2006:UsingThematicAnalysis. The last step assigns the resulting themes to the three research questions. Claude Code with the model Claude Opus 5.6 proposed the initial codes and themes from the open answers and the transcripts. The author reviewed the proposals, renamed, removed and reassigned codes, and split themes. The appendix contains the codebook with all codes, their definitions, and example quotes.

== Objectives
The case study addresses Objective 4 of this thesis. It is exploratory: it does not test hypotheses, but seeks new insights into the use of the workflow and generates ideas for its further development @runeson:2009:GuidelinesConductingReporting. Instead of hypotheses, each research question from @objectives translates into a concrete objective:

- *From RQ1:* Measure the perceived usability of the workflow and compare it with published scores for similar systems.
- *From RQ2:* Determine whether tutors consider the workflow an improvement over their previous assessment practices.
- *From RQ3:* Collect the problems that tutors encountered and the changes they request for the further development.

The first objective refers to the session, in which tutors scheduled and assessed presentations with all three grading methods. The second refers to their regular use during the semester, and the third to both. The case study thus covers the work of tutors: scheduling presentations (Objective 1) and assessing them with the three grading methods (Objective 2).

== Results
This section reports the results of the questionnaire and the interviews without interpreting them. It first describes the participants, then presents the usability and usefulness ratings, and finally summarizes the themes from the open answers and the interviews.

=== Participants
Thirteen tutors took part in the supervised session on 16 December 2026 and submitted the questionnaire. All of them rated every SUS and usefulness statement, so the ratings contain no missing values. Three of them took part in an interview.

@participants summarizes the background of the tutors. Ten of the thirteen tutors had used Artemis for at least one year. They had assessed between 4 and 60 presentations with the feature, with a median of 20. Nine tutors had previously assessed presentations without the feature. Five of them used handwritten notes, four used a spreadsheet, and five named another tool, with multiple answers possible. Four of these five tutors named an HTML file.

#figure(
  table(
    columns: 3,
    align: (left, left, center),
    table.header([*Background item*], [*Answer*], [*Tutors*]),
    table.cell(rowspan: 4)[Experience with Artemis], [Less than 6 months], [1],
    [6–12 months], [2],
    [1–2 years], [4],
    [More than 2 years], [6],
    table.cell(rowspan: 2)[Previous assessment without the feature], [Yes], [9],
    [No], [4],
    table.cell(rowspan: 3)[Previous tools (multiple answers)], [Paper or handwritten notes], [5],
    [Spreadsheet], [4],
    [Other], [5],
  ),
  caption: [Background of the thirteen tutors. Only the nine tutors with previous assessments answered the question about tools],
) <participants>

=== Usability
The SUS scores of the thirteen tutors range from 67.5 to 97.5. The mean score is 87.7 with a standard deviation of 9.3. @sus-scores shows the score of each tutor together with the mean. Ten tutors reached a score of 85 or higher, and the remaining three scores are 67.5, 75, and 77.5.

The mean score lies 21.4 points above the mean of 66.25 that Vlachogianni and Tselios report for learning management systems and similar internet platforms @vlachogianni:2022:PerceivedUsabilityEvaluation. The score of every tutor exceeds this value. On the adjective scale of Bangor et al., the mean score is closest to the adjective "excellent", which corresponds to an average score of 85.5 @bangor:2009:DeterminingWhatIndividual.

#figure(
  image("/figures/sus_scores.svg", width: 90%),
  caption: [SUS scores of the thirteen tutors, sorted by score. The solid line marks the mean of the case study, the dashed line the mean of learning platforms reported by Vlachogianni and Tselios],
) <sus-scores>

=== Perceived Usefulness
Nine tutors compared the feature with their previous approach. Eight of them agreed that the feature improves the assessment process, four of them strongly, and one tutor neither agreed nor disagreed.

@usefulness-ratings shows how all thirteen tutors rated the eight usefulness statements. The median is 4 or 5 for every statement, and no tutor strongly disagreed with any of them. Twelve tutors found the feature useful for assessing presentations, and twelve stated that the workflow fits naturally into Artemis. Eleven tutors each agreed that the feature makes the assessment quicker, easier, more productive, more effective, and more structured.

One statement received less agreement: seven tutors agreed that the feature improves their assessment of presentations, five neither agreed nor disagreed, and one disagreed. The only other disagreement concerns the statement that the feature enhances their effectiveness, with one tutor. The nine tutors with previous assessments, who can compare the feature with another approach, gave positive ratings as well: their median is 4 for each of the eight statements.

#figure(
  image("/figures/usefulness.svg", width: 100%),
  caption: [Ratings of the usefulness statements by the thirteen tutors. The numbers in the bars give the number of tutors per answer],
) <usefulness-ratings>

=== Themes from the Open Answers and Interviews
The thematic analysis of the open answers and the interviews resulted in 107 coded passages, 42 codes, and six themes. @themes lists the themes with the number of tutors who mentioned them. The interviewees also answered the questionnaire anonymously, so the table counts both sources separately.

#figure(
  {
    set par(justify: false)
    set text(hyphenate: false)
    table(
    columns: (1.5fr, 1fr, 1.1fr, 0.8fr, 2.4fr),
    align: (left, center, center, left, left),
    table.header([*Theme*], [*Open answers (of 13)*], [*Interviews (of 3)*], [*RQ*], [*Most frequent codes*]),
    [Ease of Use], [4], [3], [RQ1], [Intuitive interface],
    [Integration into Artemis], [10], [3], [RQ2, RQ3], [Saves time; automatic score calculation; everything in one place],
    [Guidance for Grading], [5], [3], [RQ1–RQ3], [Structured assessment; rubric guides the grading; unclear how to set a score],
    [Design of the User Interface], [9], [3], [RQ3], [Order of rubric levels; exercise title missing in the dialog],
    [Access Rights], [3], [1], [RQ3], [Tutors can edit all assessments; own entries cannot be deleted or moved],
    [Results and Feedback], [4], [2], [RQ3], [Students not informed automatically; overview of progress missing],
    )},
  caption: [Themes from the open answers of the questionnaire and the interviews, with the number of tutors who mentioned each theme],
) <themes>

#titled[Ease of Use.] Four tutors in the questionnaire and all three interviewees described the feature as simple or intuitive. One tutor called the rubric "excellent and easy to work with", and an interviewee summarized the feature as "quite easy to use" and "very intuitive".

#titled[Integration into Artemis.] Ten tutors in the questionnaire and all three interviewees mentioned aspects of this theme. Five tutors and two interviewees reported that the feature saves time, and four tutors named the automatic calculation of the score. All three interviewees and one tutor valued that everything is in one place: "I no longer have to open that HTML file and then copy paste the comments on Artemis." One tutor and one interviewee added that the feature avoids errors from manual calculation and copying. However, one tutor and one interviewee stated that the assessment itself did not change much, as the previous HTML file already contained a rubric.

#titled[Guidance for Grading.] This theme covers how the grading methods support the decision about a grade. Two tutors stated that the feature structures the assessment, and one tutor and one interviewee found that the rubric makes clear which rating to select. One tutor and one interviewee did not know how to choose a number of points with the score method, which provides no criteria. The interviewees disagreed on the pass/fail method: one considered it intuitive, another stated that it reveals little about a presentation.

#titled[Design of the User Interface.] Nine tutors in the questionnaire and all three interviewees named issues with the user interface. Three tutors criticized that the dialog does not show the title of the exercise. One of them had already made an error for this reason: "I graded the students for the wrong exercise because the name of the exercise was not given in the modal." Two tutors and two interviewees expected the rating levels of the rubric in the opposite order, with the lowest level on the left.

Several issues concern the steps before and during the assessment. One tutor and one interviewee found the selection of the exercise in the overview less intuitive. One tutor and one interviewee noticed that the dialog marks the remaining criteria as missing as soon as the first one is rated. Two tutors asked for less effort when scheduling, for example through a preselected date and time. Further codes concern single wishes, such as a field for notes or a shorter dialog.

#titled[Access Rights.] Two tutors and one interviewee pointed out that tutors can edit the assessments of other tutors. None of them reported a case of misuse. Two tutors criticized that they cannot delete their own entries. One of them had created a wrong entry three times during the semester and had to ask the instructor to delete it each time.

#titled[Results and Feedback.] One tutor and two interviewees criticized that students do not see their result in Artemis. The tutors therefore inform the students themselves, which takes one interviewee five to ten minutes per week. Another problem was a wrong expectation: the same interviewee had assumed that Artemis informs the students and had stopped sending messages. Two tutors missed an overview of which students in their tutor group have already presented, and one tutor and one interviewee asked how the results contribute to the course grade.

== Findings
This section interprets the results along the research questions. Six findings combine the ratings of the questionnaire with the themes from the open answers and the interviews. The first finding answers RQ1, the next three answer RQ2, and the last two answer RQ3.

#titled[Finding 1: Tutors perceive the workflow as easy to use.] The mean SUS score of 87.7 corresponds to the adjective "excellent" @bangor:2009:DeterminingWhatIndividual, and even the lowest score lies above the mean of learning platforms. The open answers and interviews support this rating: tutors describe the feature as simple and intuitive, and all three interviewees agree. The tutors reached these ratings with all three grading methods in one session, which suggests that the grading methods do not make the workflow difficult to use.

#titled[Finding 2: The main perceived benefit is less effort.] Eleven of the thirteen tutors agree that the feature makes the assessment quicker, and eleven that it makes it easier. The open answers and interviews explain why. The system calculates the score, and tutors no longer copy results and comments from one tool to another. The integration into Artemis thus removes steps that cost time and cause errors.

#titled[Finding 3: The feature changes the process more than the assessment itself.] Only seven of the thirteen tutors agree that the feature improves their assessment of presentations, the lowest agreement of all statements. One explanation lies in the previous approach. Tutors who already used an HTML file with a rubric assess with similar criteria as before, only within Artemis. The feature thus supports how tutors record and calculate an assessment, whereas the criteria of the course determine how they judge a presentation.

#titled[Finding 4: Rubrics give tutors more guidance than the other grading methods.] Tutors praise the clear criteria of the rubric, but some are unsure how many points to give with the score method, and one interviewee found that pass/fail reveals little. This uncertainty does not result from the user interface, but from missing criteria. The choice of the grading method therefore affects how confidently tutors assess. Only a few tutors commented on this aspect, so the finding is tentative.

#titled[Finding 5: Small gaps in the interface lead to errors that tutors cannot correct.] The most frequent criticism in the questionnaire concerns a detail: the dialog does not show the title of the exercise. Its consequence is larger, because an assessment can end up in the wrong exercise. Tutors can edit their entries, but they can neither delete them nor move them to another exercise. A missing title and a restricted permission, each a minor issue on its own, together create additional work for tutors and instructors.

#titled[Finding 6: The workflow ends before the result reaches the student.] The feature covers scheduling and assessment, but tutors still inform the students outside of the workflow. This reduces the time that the feature saves. One interviewee even assumed that Artemis informs the students automatically. This expectation shows that tutors regard the communication of the result as part of the workflow.

#blank-line
Together, the findings answer the research questions. Tutors perceive the usability of the workflow as high (RQ1). They consider it more useful than their previous practices, mainly because it saves effort and because everything takes place in Artemis (RQ2). The remaining issues concern the prevention and correction of errors and the communication of results rather than the workflow as a whole (RQ3).

== Discussion <discussion>
This section relates the findings to the literature, discusses possible disadvantages of the feature, and describes how the development continued.

#titled[Usability in Context.] The mean SUS score is high compared with published scores, but two aspects limit this comparison. First, the published mean covers entire learning platforms @vlachogianni:2022:PerceivedUsabilityEvaluation, whereas the tutors rated a single feature with a narrow purpose. Second, all participants had already used the feature during the semester. McLellan et al. report that users with extensive experience rate a product up to 15 to 16% higher than users with little or no experience @mclellan:2012:EffectExperienceSystem. The score therefore describes the usability for tutors who know the feature, and first-time users could rate it lower.

#titled[Less Effort, Similar Judgment.] The perceived reduction of effort matches the results of Atkinson and Lim. In their study, a rubric within a learning management system reduced the marking time by an estimated 40% compared with the same rubric in Word and Excel @atkinson:2013:ImprovingAssessmentProcesses. Several tutors in the case study describe a similar change, because they previously worked with a rubric in a separate HTML file. In both cases, the benefit results from the integration and not from the rubric alone. This fits the lower agreement that the feature improves the assessment itself: Jonsson and Svingby conclude that rubrics can make scoring more reliable, but do not ensure a valid judgment on their own @jonsson:2007:UseScoringRubrics. The quality of an assessment still depends on the criteria that a course defines.

#titled[Choice of the Grading Method.] The case study indicates that the simpler grading methods shift effort from the configuration to the assessment. Pass/fail and score need no criteria, so instructors create such a presentation task quickly, but tutors then have to decide on their own what a result means. This matters in courses with many tutors, because assessors apply even explicit criteria differently @degrez:2012:HowEffectiveAre. Courses that use the score method should therefore give their tutors written criteria, for example in the description of the presentation task.

#titled[Possible Disadvantages.] The structure of the feature also has a cost. The system calculates the score of a rubric from the selected rating levels, and tutors cannot adjust it if it does not match their overall impression.

#titled[Development after the Case Study.] The development of the feature continued after the session, and the author has implemented solutions for three of the reported issues. Tutors can no longer edit presentations that someone else assessed, the dialog shows the title of the presentation task, and students see their presentations with the results in Artemis.

Two of the frequently reported issues remain. Tutors still cannot delete presentations. This restriction is deliberate, because the feature follows the access rights of Artemis: for exercises, only instructors delete assessments. The title in the dialog instead addresses a cause of wrong entries. The rating levels of a rubric still start with the highest level. Tutors and interviewees expected the opposite order, so a future version should start with the lowest level.

== Limitations
This section discusses the validity of the case study along the four aspects that Runeson and Höst distinguish: construct validity, internal validity, external validity, and reliability @runeson:2009:GuidelinesConductingReporting.

#titled[Construct Validity.] Construct validity concerns whether the measures represent what the research questions investigate @runeson:2009:GuidelinesConductingReporting. Davis showed that his original statements measure perceived usefulness reliably @davis:1989:PerceivedUsefulnessPerceived, but the case study did not test this for the adapted statements of the questionnaire. The SUS ratings refer to the session, in which each tutor assessed only one presentation per grading method in a test course. All three interviewees stated that no statement in the questionnaire was unclear to them. The case study did not measure the duration of an assessment or the number of errors, so all statements about effort describe the perception of the tutors.

#titled[Internal Validity.] The author of this thesis developed the feature and conducts the case study, so tutors may rate the feature more favorably than they would otherwise. During the semester, the tutors used different versions of the feature and assessed different numbers of presentations with it. Prior experience with a product leads to higher usability ratings @mclellan:2012:EffectExperienceSystem, so the ratings may partly reflect this experience rather than the feature itself.

#titled[External Validity.] The case study covers the tutors of one course at one university. The small number of participants does not allow statistical generalization. Instead, the findings are relevant for courses with similar characteristics, such as tutor groups in which students present exercises @runeson:2009:GuidelinesConductingReporting. The three interviewees volunteered, so their views may reflect tutors who are more motivated or more critical than others. In addition, the case study covers only the work of tutors: it does not evaluate the configuration of presentation tasks by instructors (Objective 1) or the view of students on their results (Objective 3).

#titled[Reliability.] Reliability concerns to what extent the data and the analysis depend on the specific researcher @runeson:2009:GuidelinesConductingReporting. Claude Code proposed the codes, and the author alone reviewed them, so the themes may reflect the interpretation of the tool and of the author. The combination of questionnaire and interviews partly counters this threat, as each source can confirm or question the other.