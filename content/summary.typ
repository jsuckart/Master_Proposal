#import "/utils/todo.typ": TODO
#import "/utils/titled.typ": titled, blank-line

= Summary <summary>
This chapter reports which objectives of the thesis the presentation assessment feature achieves and which remain open. It then summarizes the contributions of the thesis and outlines future work.

== Status
The presentation assessment feature fulfills the first two objectives, the configuration of presentation tasks and the structured assessment workflow. It fulfills the third objective, the integration of the results into Artemis, only in part: students see their results within the course, but not the written feedback, and the results do not contribute to the score of the course yet. The case study in @case-study fulfills the fourth objective, the exploration of the workflow in practice.

=== Realized Goals
Instructors create presentation tasks in a course, either standalone or linked to an exercise, and select one of three grading methods: pass/fail, score, or rubric. A dialog guides them through the details, the grading method, and its configuration, and asks only for the information that the selected method requires. For the score method, instructors define the maximum number of points. For the rubric method, they define weighted criteria with three or five rating levels, and the dialog shows whether the weights sum up to 100~%. Instructors can adapt a rubric after the first assessments: they can change the texts and weights of the criteria, and the system recalculates the scores of all assessed presentations. Instructors also edit and delete presentation tasks and remove presentations from them. They can also export a rubric as a template and import it into another presentation task.

Instructors and tutors schedule the presentation of each student with its date, language, and mode, in person with a location or online with a meeting link. They record the result in the form of the grading method together with written feedback, either after the scheduling or in one step after the presentation. For a rubric, the assessor selects one rating level per criterion, optionally with a comment, and the system previews and calculates the score from the weighted rating levels. An overview lists all presentations of a course with their status and result, shows how many of them are assessed or pending, and allows tutors to search and filter them.

The system records the assessor of each presentation, and tutors can edit only the presentations that they assess themselves. Students find a list of their presentations in the course, with the date and the result of each presentation.

The system rejects changes that rely on an outdated state of a presentation task, restricts every action to the roles that need it, and includes the presentation data in the export of personal data. Integration tests on the server, unit tests on the client, and end-to-end tests cover the workflow. #TODO[Result of the performance measurement of QA6.]

=== Open Goals <open-goals>
Four functional requirements remain open or are fulfilled only partially. The view for students shows the result of a presentation, but neither the written feedback nor the selected rating levels of a rubric. Students receive this information only through the export of their personal data so far. The results of presentations do not contribute to the score of the course, so instructors still have to transfer them to the grading of the course themselves. Students cannot submit material, such as slides, for their presentations, and assessors therefore cannot access it during the assessment. Team presentations are supported only partially: an assessor can schedule one presentation for several students and enter one result for all of them, but the system creates an individual presentation for each student and keeps no shared result.

The thesis prioritized the configuration and the assessment over these requirements. The three grading methods, which extend the original objectives, required a rubric model with weighted criteria and the recalculation of scores, and the case study depends on a complete assessment workflow. The integration into the grading of the course additionally requires a decision on how presentation results relate to the existing presentation score of Artemis and to the grading key of a course. The submission of material requires the storage of files with their own rules for access and deletion, and a shared result for teams requires a concept of teams that is independent of team exercises.

== Conclusion
Artemis offered no workflow for the assessment of presentations. Instructors and tutors organized presentations and documented the results outside the platform, which caused additional effort and gave students little insight into their assessment. This thesis addresses the problem with a presentation assessment feature that covers the workflow from the configuration of a presentation task to the result.

The thesis makes three contributions. First, it specifies the requirements of a generic workflow for presentation assessment. The workflow does not depend on a specific course or exercise type and supports three grading methods, from a simple pass/fail decision to a rubric with weighted criteria. Second, it designs and implements this workflow as part of Artemis, where tutors already use it in a course. Third, it explores the use of the workflow in a case study with thirteen tutors.

The case study answers the three research questions. Tutors perceive the usability as high, with a mean SUS score of 87.7 (RQ1). They consider the workflow more useful than their previous practices, mainly because it saves effort and keeps the assessment in one place (RQ2). The remaining issues concern the prevention and correction of errors and the communication of results (RQ3). As the case study covers a single course and a small group of tutors, these results do not generalize to other courses.

The case study also shows a limit of the feature. It makes the assessment faster and easier, but fewer tutors see an improvement of the assessment itself. A learning platform can structure an assessment, whereas its quality still depends on the criteria that instructors define.

== Future Work
The next step is to close the open goals. The results of presentations could enter the grading of the course through the existing presentation score of Artemis, so that instructors can combine them with the points of exercises and with the grading key. The submission of material would let students upload their slides, and assessors could open them during the presentation. A team concept would allow one shared result for all members of a team, which assessors can still adapt for individual students.

The case study provides further suggestions for improvement. @open-suggestions groups those that remain open into five categories.

#figure(
  {
  set par(justify: false, leading: 0.65em)
  set text(hyphenate: false)
  table(
    columns: (1.4fr, 3.5fr, 0.35fr, 0.35fr),
    align: left,
    table.header([*Category*], [*Open suggestions*], [*Q*], [*I*]),
    [Results and feedback], [Show students the written feedback and notify them about results; separate internal remarks from feedback; generate a feedback message; show the contribution to the course grade], [2], [2],
    [Overview of presentations], [Filter by tutorial group; show which students still have to present; sort by student name; select the exercise in the dialog], [3], [1],
    [Scheduling and correction], [Preselect the current date and time; accept meeting links without a protocol; suggest rooms; show the tutorial group in the student search; let tutors delete or move their own entries], [4], [1],
    [Assessment dialog], [Start the rating levels with the lowest level; mark missing criteria only when saving; shorten the dialog; enlarge the remark field; add a field for notes; link the problem statement and the submission], [5], [3],
    [Support for grading], [Provide criteria for the score method; allow tutors to adjust the calculated score], [2], [1],
  )
  },
  caption: [Open suggestions from the case study by category, with the number of tutors who made at least one of them in the questionnaire (Q, of 13) and in the interviews (I, of 3)],
) <open-suggestions>

#titled[Results and feedback.] This category matters most for the workflow as a whole, because tutors still send the feedback to their students themselves. The view for students should therefore show the written feedback and the rating levels of a rubric, and a notification could announce a new result. Remarks that are only meant for the course staff would then need a separate field.

#titled[Overview of presentations.] Tutors want to see at a glance who in their tutorial group still has to present. A filter by tutorial group and a list sorted by name would support this.

#titled[Scheduling and correction.] Some tutors assess a presentation while it takes place, so the dialog could preselect the current date and time. Tutors could also delete their own entries within a short time after the creation. This would let them correct mistakes without an instructor and still protect older assessments.

#titled[Assessment dialog.] Most of these suggestions are small changes to the interface. The order of the rating levels should come first, because tutors mentioned it most often.

#titled[Support for grading.] A short description of what the points mean would help tutors with the score method. An adjustable rubric score needs more consideration, because it gives tutors more freedom but makes the results less comparable.

#blank-line
Beyond these suggestions, the assessment of presentations could involve more perspectives. The literature recommends peer assessment and self-assessment for the development of presentation competence, and existing tools already let peers rate presentations while they take place. Artemis could let students rate the presentations of their peers with the same rubric and compare these ratings with the assessment of the tutor. Several tutors could also assess the same presentation, and the system could show where their ratings differ, which addresses the dependence of presentation assessments on the assessor. Instructors currently exchange rubric templates as files, and a shared collection within Artemis would make proven rubrics easier to find and reuse.

Further studies could extend the case study. It covers neither the configuration by instructors nor the perspective of students. A study in several courses could include both groups as well as tutors who use the feature for the first time.
