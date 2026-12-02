#import "/utils/todo.typ": TODO

= Summary <summary>
This chapter reports which objectives of the thesis the presentation assessment feature achieves and which remain open. It then summarizes the contributions of the thesis and outlines future work.

== Status
The presentation assessment feature fulfills the first two objectives, the configuration of presentation tasks and the structured assessment workflow. It fulfills the third objective, the integration of the results into Artemis, only in part: the view for students is still under development, and the results do not contribute to the score of the course yet. The fourth objective, the exploration of the workflow in practice, is the subject of the case study in @case-study.

=== Realized Goals
Instructors create presentation tasks in a course, either standalone or linked to an exercise, and select one of three grading methods: pass/fail, score, or rubric. A dialog guides them through the details, the grading method, and its configuration, and asks only for the information that the selected method requires. For the score method, instructors define the maximum number of points. For the rubric method, they define weighted criteria with three or five rating levels, and the dialog shows whether the weights sum up to 100~%. Instructors can adapt a rubric after the first assessments: they can change the texts and weights of the criteria, and the system recalculates the scores of all assessed presentations. Instructors also edit and delete presentation tasks and remove presentations from them.

Instructors and tutors schedule the presentation of each student with its date, language, and mode, in person with a location or online with a meeting link. They record the result in the form of the grading method together with written feedback, either after the scheduling or in one step after the presentation. For a rubric, the assessor selects one rating level per criterion, optionally with a comment, and the system previews and calculates the score from the weighted rating levels. An overview lists all presentations of a course with their status and result, shows how many of them are assessed or pending, and allows tutors to search and filter them.

The system rejects changes that rely on an outdated state of a presentation task, restricts every action to the roles that need it, and includes the presentation data in the export of personal data. Integration tests on the server, unit tests on the client, and end-to-end tests cover the workflow. #TODO[Result of the performance measurement of QA6.]

=== Open Goals <open-goals>
#TODO[Update before submission: move the recording of the assessor (FR13) and the view for students (FR15) to the realized goals once they are merged.]
The view for students is not part of the feature at the time of writing. Students receive the result and the feedback of their presentations only through the export of their personal data so far. This view is under development and will become part of this thesis.

Three further requirements remain open or are fulfilled only partially. The results of presentations do not contribute to the score of the course, so instructors still have to transfer them to the grading of the course themselves. Students cannot submit material, such as slides, for their presentations, and assessors therefore cannot access it during the assessment. Team presentations are supported only partially: an assessor can schedule one presentation for several students and enter one result for all of them, but the system creates an individual presentation for each student and keeps no shared result.

The thesis prioritized the configuration and the assessment over these requirements. The three grading methods, which extend the original objectives, required a rubric model with weighted criteria and the recalculation of scores, and the case study depends on a complete assessment workflow. The integration into the grading of the course additionally requires a decision on how presentation results relate to the existing presentation score of Artemis and to the grading key of a course. The submission of material requires the storage of files with their own rules for access and deletion, and a shared result for teams requires a concept of teams that is independent of team exercises.

== Conclusion
#TODO[Write the conclusion once the case study is complete (planned for 2026-12-16): recap the problem that the thesis solves and discuss its contributions, including the answers to the research questions.]

== Future Work
The next step is to close the open goals. The results of presentations could enter the grading of the course through the existing presentation score of Artemis, so that instructors can combine them with the points of exercises and with the grading key. The submission of material would let students upload their slides, and assessors could open them during the presentation. A team concept would allow one shared result for all members of a team, which assessors can still adapt for individual students.

Beyond these requirements, the assessment of presentations could involve more perspectives. The literature recommends peer assessment and self-assessment for the development of presentation competence, and existing tools already let peers rate presentations while they take place. Artemis could let students rate the presentations of their peers with the same rubric and compare these ratings with the assessment of the tutor. Several tutors could also assess the same presentation, and the system could show where their ratings differ, which addresses the dependence of presentation assessments on the assessor. Instructors could reuse proven rubrics across presentation tasks and courses instead of defining them again for each task.

#TODO[Add the improvements that the tutors suggest in the case study.]
