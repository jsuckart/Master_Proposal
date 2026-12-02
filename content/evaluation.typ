#import "/utils/todo.typ": TODO

= Case Study <case-study>
This chapter presents the case study in which tutors of the course Introduction to Programming used the presentation assessment feature in the winter semester 2026/27. It first describes the design of the case study and derives its objectives from the research questions in Chapter 1. It then reports the results, interprets them as findings, and discusses them. The chapter closes with the limitations of the case study.

== Design
The case study addresses the three research questions from Chapter 1. It follows the guidelines for case study research in software engineering by Runeson and Höst, who describe a case study as an empirical method that investigates a contemporary phenomenon in its context @runeson:2009:GuidelinesConductingReporting. In this case study, the phenomenon is the assessment of presentations with the presentation assessment feature, and the context is a university course in which tutors assess the presentations of students. The research questions ask both for ratings and for experiences, so the case study combines a questionnaire with semi-structured interviews. This methodological triangulation lets the interviews explain the ratings of the questionnaire and reveals issues and needs that a questionnaire alone does not capture @runeson:2009:GuidelinesConductingReporting @boland:2014:ExpertderivedUserNeeds.

=== Setting and Participants
The case study takes place in the course Introduction to Programming at the Technical University of Munich in the winter semester 2026/27. In the tutor groups of the course, students present exercises that they solved at home beforehand. #TODO[Number of presentations per student and their role in the course.] The tutors of the course assess these presentations with the presentation assessment feature. From the start of the semester, they used a version of the feature without grading methods. The version with the three grading methods pass/fail, score, and rubric has been available since the end of November 2026.

The participants are tutors of the course who assessed presentations with the feature. Up to 19 tutors take part in the case study. Participation is voluntary, and the tutors give their consent before the questionnaire and the interview.

=== Procedure
The case study consists of two parts. In the first part, the tutors used the feature in their regular work during the semester: they scheduled the presentations of the students in their tutor groups and assessed them. This part captures the use of the feature in its actual context, which a task-based session cannot reproduce @boland:2014:ExpertderivedUserNeeds. However, the tutors worked with different versions of the feature and used the grading methods for only a short time, so their experiences from this part are hard to compare.

The second part is therefore a supervised session on 16 December 2026 with the current version of the feature. Before the session, an instructor creates three presentation tasks in a test course, one for each grading method. In a joint session, each participating tutor schedules and assesses one presentation for each of the three presentation tasks on their own. The tutors work on the presentation tasks in a fixed order of increasing complexity: pass/fail, score, and rubric. Usability ratings after a time-restricted test in a lab are similar to those after six months of use @boyd:2019:HowPeopleJudge, so the session complements the regular use with comparable conditions for all tutors.

Directly after the tasks, each tutor fills in the questionnaire on their own, before any discussion in the group @brooke:1996:SUSQuickDirty. Afterwards, two to three tutors who volunteer take part in an individual interview. #TODO[Timing of the interviews.]

=== Instruments
The case study uses two instruments: an online questionnaire and a semi-structured interview. The appendix contains both.

*Questionnaire.* The questionnaire consists of 22 items in four parts. The first part asks for the background of the tutors: their experience with Artemis, the number of presentations they assessed with the feature, and whether they assessed presentations before. Tutors who assessed presentations without the feature before also state which tools they used and rate whether the feature improves the assessment compared with their previous approach. Prior experience with a product leads to higher usability ratings, so the background helps to interpret the ratings @mclellan:2012:EffectExperienceSystem.

The second part is the System Usability Scale (SUS) for RQ1 @brooke:1996:SUSQuickDirty. Its ten statements alternate between positive and negative wording, and the tutors rate them on a five-point scale from strongly disagree to strongly agree. The answers result in a score between 0 and 100. The SUS is short, freely available, and reliable @brooke:1996:SUSQuickDirty, and published scores allow comparisons: Bangor et al. relate SUS scores to adjective ratings such as good or excellent @bangor:2009:DeterminingWhatIndividual, and Vlachogianni and Tselios report a mean score of 66.25 for learning management systems and similar internet platforms @vlachogianni:2022:PerceivedUsabilityEvaluation.

The third part addresses the perceived usefulness for RQ2. Davis defines perceived usefulness as the degree to which a person believes that using a system would enhance their job performance @davis:1989:PerceivedUsefulnessPerceived. The case study aims to understand the perceived usefulness rather than to predict the acceptance of the feature, so four statements adapt this construct to the assessment of presentations instead of using the original scale. They ask whether the feature made the assessment easier, whether it helped to assess in a structured manner, whether the workflow fits naturally into Artemis, and whether the tutors would prefer the feature for future assessments. The tutors rate them on the same five-point scale. The fourth part consists of three open questions for RQ3: what worked particularly well, which difficulties or confusing parts the tutors encountered, and what they would change or improve.

*Interview.* The interview is semi-structured: its questions are planned, but the course of the conversation decides their order and allows follow-up questions @runeson:2009:GuidelinesConductingReporting. Ten questions guide the interview. An open first question asks for the overall experience, and an open last question asks for further aspects. Four questions address RQ2 and compare the assessment with the feature to previous practices, including advantages, disadvantages, and the integration into Artemis. Four questions address RQ3 and ask for difficulties, missing functionality, unnecessary effort, and desired changes. Such questions bring up needs and wishes of the users that a questionnaire does not capture @boland:2014:ExpertderivedUserNeeds. The question on unnecessary effort also informs RQ1.

=== Data Analysis
The questionnaire and the interviews are analyzed separately, and the results of both are then related to each other.

*Questionnaire.* For each tutor, the answers to the SUS result in one score. The contribution of each positively worded statement is its scale position minus one, and the contribution of each negatively worded statement is five minus its scale position. The sum of all contributions multiplied by 2.5 gives a score between 0 and 100 @brooke:1996:SUSQuickDirty. The scores of single statements are not meaningful on their own @brooke:1996:SUSQuickDirty, so the analysis reports only the overall score. The scores of all tutors are summarized by their mean, standard deviation, minimum, and maximum. The mean is placed on the adjective scale of Bangor et al. @bangor:2009:DeterminingWhatIndividual and compared with the mean score for learning management systems @vlachogianni:2022:PerceivedUsabilityEvaluation. The answers to the usefulness statements and to the background questions are summarized by their distribution and by their median for each statement. The analysis is limited to descriptive statistics, as the small number of tutors does not allow meaningful tests for statistical significance.

*Open answers and interviews.* #TODO[Recording and transcription of the interviews: decide and describe.] The open answers and the interview transcripts are analyzed with thematic analysis, a method for identifying, analyzing, and reporting patterns in qualitative data @braun:2006:UsingThematicAnalysis. The analysis follows its six phases: familiarizing with the data, generating initial codes, searching for themes, reviewing themes, defining and naming themes, and producing the report. The coding is inductive: the codes emerge from the data instead of from a predefined coding frame @braun:2006:UsingThematicAnalysis. The resulting themes are then assigned to RQ2 and RQ3.

== Objectives
The case study addresses Objective 4 of this thesis. It is exploratory: it does not test hypotheses, but seeks new insights into the use of the workflow and generates ideas for its further development @runeson:2009:GuidelinesConductingReporting. Instead of hypotheses, each research question from Section 1.3 translates into a concrete objective:

- *From RQ1:* Measure the usability of the workflow as tutors rate it after scheduling and assessing presentations with all three grading methods in the session, and compare this rating with published scores for similar systems.
- *From RQ2:* Determine whether tutors consider the workflow an improvement over their previous assessment practices, based on their experience from the regular use during the semester.
- *From RQ3:* Collect the problems that tutors encountered and the changes they request, from both the regular use and the session, as input for the further development of the feature.

The case study covers the work of tutors: scheduling presentations (Objective 1) and assessing them with the three grading methods (Objective 2).

== Results
#TODO[
  Pending: the supervised session takes place on 16 December 2026; this section is written afterwards.
  Summarize the most interesting results of your evaluation (without interpretation). Additional results can be put into the appendix.
]

== Findings
#TODO[
  Pending: the supervised session takes place on 16 December 2026; this section is written afterwards.
  Interpret the results and conclude interesting findings
]

== Discussion
#TODO[
  Pending: the supervised session takes place on 16 December 2026; this section is written afterwards.
  Discuss the findings in more detail and also review possible disadvantages that you found
]

== Limitations
The validity of the case study is discussed along the four aspects that Runeson and Höst distinguish: construct validity, internal validity, external validity, and reliability @runeson:2009:GuidelinesConductingReporting.

*Construct validity.* Construct validity concerns whether the measures represent what the research questions investigate @runeson:2009:GuidelinesConductingReporting. Davis showed that his original statements measure perceived usefulness reliably @davis:1989:PerceivedUsefulnessPerceived, but this was not tested for the adapted statements of the questionnaire. The SUS ratings refer to the session, in which each tutor assessed only one presentation per grading method in a test course. #TODO[After the session: did the tutors interpret the statements and questions as intended?]

*Internal validity.* The author of this thesis developed the feature and also conducts the case study, so tutors may rate the feature more favorably than they would otherwise. During the semester, the tutors used different versions of the feature and assessed different numbers of presentations with it. Prior experience with a product leads to higher usability ratings @mclellan:2012:EffectExperienceSystem, so the ratings may partly reflect this experience rather than the feature itself.

*External validity.* The case study covers the tutors of one course at one university. The small number of participants does not allow statistical generalization. Instead, the findings are relevant for courses with similar characteristics, such as tutor groups in which students present exercises @runeson:2009:GuidelinesConductingReporting. In addition, the case study covers only the work of tutors: the configuration of presentation tasks by instructors (Objective 1) and the view of students on their results (Objective 3) are not evaluated.

*Reliability.* Reliability concerns to what extent the data and the analysis depend on the specific researcher @runeson:2009:GuidelinesConductingReporting. The author coded the open answers and the interviews alone, so the themes may reflect the author's interpretation. The combination of questionnaire and interviews partly counters this threat, as each source can confirm or question the other.