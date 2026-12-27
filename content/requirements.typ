#import "/utils/todo.typ": TODO
#import "/utils/fr_qa_c.typ": FR, QA, C
#import "/figures/use_case_diagram.typ": use-case-diagram
#import "/figures/analysis_object_model.typ": analysis-object-model
#import "/figures/activity_diagram.typ": activity-diagram

= Requirements <requirements>

This chapter specifies the requirements of the presentation assessment feature from the perspective of the application domain. It follows the requirements analysis approach by Bruegge and Dutoit and describes the system independently of implementation technologies @bruegge:2010:ObjectorientedSoftwareEngineering. The chapter first outlines the purpose, scope, and objectives of the system. It then specifies functional requirements, quality attributes, and constraints, and finally refines them through scenarios, a use case model, an analysis object model, a dynamic model, and the user interface.

== Overview
Presentations allow students to demonstrate different competencies. Courses that include presentations require instructors to schedule them, define how they assess them, record the results, and communicate the results to the students. The proposed system supports this complete process within the learning platform that the course already uses. Instructors and tutors organize, assess, and document presentations in one place, and students receive their results and feedback in the same environment as their other course activities.

The system addresses three main objectives. First, instructors configure presentation tasks for different contexts: a presentation task either stands alone within a course or complements an exercise. Each presentation task uses one grading method, which determines how assessors express the result. Second, tutors and instructors assess presentations according to this configuration and provide written feedback. Third, the system makes results and feedback available to the students and connects them to the existing grading of the course.

The scope covers the assessment process from the configuration of a presentation task to the communication of its result. The system supports presentations in person or online, and instructors can schedule the presentation of each student individually. Several students who present together receive one shared result, which assessors can adapt for individual students.

== Requirements
A presentation task is the central concept of the system. It defines how instructors and tutors of a course assess one kind of presentation, for example the final presentation of a project. Each presentation task belongs to a course and optionally refers to an exercise whose content the students present. A presentation is the delivery of a presentation task by one student at a specific date, in person or online, and an assessment evaluates this presentation according to the presentation task. Separating the presentation task from the individual presentations allows instructors to define the assessment once and apply it to every student who presents.

The grading method of a presentation task determines the form of the result. Pass/fail states whether a student met the requirements, a score awards points up to a defined maximum, and a rubric rates the presentation against weighted criteria on a predefined rating scale. Instructors choose the method that matches the purpose of the presentation task. Assessors then record the result in the form of this method together with written feedback. The following subsections specify the functional requirements, including those the system does not fulfill yet, the quality attributes according to the categories usability, reliability, performance, and supportability (URPS) @bruegge:2010:ObjectorientedSoftwareEngineering, and the constraints of the system.

=== Functional Requirements

The functional requirements (FR) describe the interactions between the system and its actors: instructors, tutors, and students. FR1–FR9 cover the configuration of presentation tasks and the organization of presentations, FR10–FR14 cover the assessment, and FR15–FR16 cover the communication and integration of results. @open-goals reports which requirements the system does not fulfill yet.

#FR("Create Presentation Task")[An instructor can create a presentation task within a course and specify its title and an optional description.]
#FR("Link Presentation Task to Exercise")[An instructor can link a presentation task to an exercise of the same course. Without a link, the presentation task stands alone within the course.]
#FR("Select Grading Method")[An instructor can select one grading method for each presentation task: pass/fail, score, or rubric. The grading method remains fixed after the creation of the presentation task.]
#FR("Define Maximum Score")[An instructor can define the maximum number of points for a presentation task with the score method.]
#FR("Define Rubric")[An instructor can define the rubric of a presentation task with the rubric method. A rubric consists of weighted criteria, each with a name, an optional description, and a rating scale with optional level descriptions. The weights of all criteria sum up to 100~%.]
#FR("Adapt Rubric")[An instructor can adapt the rubric of a presentation task. Before the first assessment, the instructor can replace the complete rubric. Afterwards, the instructor can change only the texts and weights of the criteria, and the system recalculates the results of all assessed presentations.]
#FR("Manage Presentation Tasks")[An instructor can edit and delete presentation tasks and remove presentations from a presentation task.]
#FR("Schedule Presentation")[An instructor or tutor can schedule the presentation of a student for a presentation task and specify date, time, language, and whether the presentation takes place in person or online, together with the location or the meeting link.]
#FR("Submit Presentation Material")[A student can submit material for a presentation, such as slides, and assessors can access this material during the assessment.]
#FR("Assess Presentation")[An assessor can record the result of a presentation in the form of the grading method: a pass/fail decision, a number of points up to the maximum, or one rating level per criterion with an optional comment. The assessor can add a general remark as written feedback.]
#FR("Calculate Rubric Score")[The system calculates the score of a rubric assessment from the weighted rating levels and shows a preview of the score during the assessment.]
#FR("Assess Team Presentations")[An instructor or tutor can schedule one presentation for a team of students, and an assessor can assess this presentation as a whole with one shared result for all team members.]
#FR("Record Assessor")[The system records the assessor of each assessed presentation.]
#FR("Monitor Assessment Progress")[Instructors and tutors can view all presentations of a presentation task as well as a course-wide overview with the status and result of each presentation, and they can search and filter these presentations.]
#FR("View Presentation Result")[A student can view the result and the feedback of their presentations within the course.]
#FR("Integrate Results into Grading")[The result of a presentation can contribute to the overall score of the course.]

=== Quality Attributes

The quality attributes (QA) describe how well the system fulfills its functional requirements. They follow the URPS categories by Bruegge and Dutoit @bruegge:2010:ObjectorientedSoftwareEngineering. The usability attributes carry the highest priority, as the system targets an intuitive assessment workflow for instructors and tutors.

#QA("Usability")[The system follows the interaction patterns, layouts, and terminology of the learning platform, so that instructors and tutors can use it without additional training.]
#QA("Usability")[The system guides instructors step by step through the configuration of a presentation task and asks only for the information that the selected grading method requires.]
#QA("Usability")[The system validates inputs immediately and explains invalid entries, for example criterion weights that do not sum up to 100~% or points above the maximum.]
#QA("Reliability")[The system rejects changes that rely on an outdated state, so that concurrent changes to a presentation task and its assessments never produce inconsistent results, such as a score calculated with outdated weights.]
#QA("Reliability")[The system restricts every action to the roles that need it: instructors configure presentation tasks, tutors assess presentations, and students view only their own results.]
#QA("Performance")[The overview of all presentations of a course loads within two seconds in a course with 2,000 students#footnote[The Artemis performance guidelines name 2,000 students as the course size that tests should simulate: https://docs.artemis.tum.de/developer/guidelines/performance\#test-with-realistic-data-loads (accessed 2026-11-25).], each of whom has a presentation for each of three presentation tasks.]
#QA("Supportability")[The system allows adding further grading methods and rating scales without changing the steps of the configuration and assessment workflow.]

=== Constraints

The constraints (C) describe conditions that the environment of the system and the scope of the thesis impose on its realization.

#C("Implementation")[The system extends Artemis and reuses its course structure, user roles, and user interface components.]
#C("Implementation")[The realization follows the development guidelines of Artemis, including its guidelines for inclusive language and terminology.]
#C("Interface")[The system provides all texts in English and German.]
#C("Legal")[The system processes personal data according to the principle of data economy, includes presentation data in the export of personal data, and removes it together with the account of a user.]
#C("Operations")[Instructors can enable the system per course, and its introduction preserves all existing data of Artemis.]

== System Models

This section refines the requirements through models of the application domain @bruegge:2010:ObjectorientedSoftwareEngineering. Scenarios illustrate the use of the system from the perspective of individual actors, and the use case model generalizes them. The analysis object model describes the concepts of the application domain and their relationships, and the dynamic model describes the lifecycle of a presentation. The user interface finally shows how instructors, tutors, and students interact with the system.

=== Scenarios

A scenario describes a concrete use of the system by individual actors from their point of view @bruegge:2010:ObjectorientedSoftwareEngineering. This subsection describes one visionary scenario, which covers the complete process including the requirements that the system does not fulfill yet, and one demo scenario, which covers the requirements that the system fulfills.


#block[*Visionary Scenario*]

An instructor of a project course creates a presentation task for the final presentations, links it to the project exercise, and defines a rubric with weighted criteria. The result counts 20 % toward the overall course score. Tutors schedule one presentation per team, and the students upload their slides. During a presentation, a tutor views the slides, rates each criterion, and sees the score immediately. All team members receive the shared result, and the tutor adjusts it for one student. Each student then views the result and the feedback in the course. The result appears in the student’s overall course score.

#block[*Demo Scenario*]

An instructor creates a presentation task, links it to an exercise, and defines a rubric with three weighted criteria. A tutor schedules the presentation of a student, in person and in English. During the presentation, the tutor selects one rating level per criterion and sees a preview of the score. The tutor then adds feedback and saves the assessment, and the system records the tutor as the assessor. After the first assessments, the instructor shifts weight from one criterion to another, and the system recalculates all scores. Finally, the instructor filters the overview for unassessed presentations.

=== Use Case Model

@use-case-diagram shows the use case model of the system. It contains three actors: instructors configure presentation tasks, tutors organize and assess presentations, and students deliver presentations and receive their results. Instructors can perform all use cases of tutors, which the model expresses as a generalization of the actor tutor.

#figure(
  use-case-diagram,
  caption: [Use case model of the presentation assessment feature. Grey use cases correspond to requirements that the feature does not fulfill yet or fulfills only partially],
) <use-case-diagram>

The use cases of the instructor cover the configuration. Create Presentation Task comprises the details, the link to an exercise, the grading method, and the maximum score for the score method (FR1–FR4). Define Rubric extends this use case if the instructor selects the rubric method (FR5). Manage Presentation Tasks covers all changes after the creation, including the adaptation of the rubric (FR6, FR7).

The use cases of the tutor follow the course of a presentation. Schedule Presentation creates the presentation of a student with its date, language, and mode without entering the result yet (FR8). Assess Presentation records the result in the form of the grading method together with written feedback, and the system calculates the rubric score and records the assessor (FR10, FR11, FR13). Assess Team Presentation extends this use case to presentations of several students (FR12). Monitor Assessment Progress provides an overview of all presentations with their status and result (FR14).

Students submit material for their presentations, such as slides, and view the result and feedback of their presentations within the course (FR9, FR15).

@uc-create and @uc-assess describe the two most important use cases in detail, following the use case template of Bruegge and Dutoit @bruegge:2010:ObjectorientedSoftwareEngineering.

#figure(
  table(
    columns: (auto, 1fr),
    align: (left + top, left + top),
    [*Use case name*], [Create Presentation Task],
    [*Participating actors*], [Instructor],
    [*Flow of events*], [
      + The instructor starts the creation of a presentation task in the course.
      + The system asks for the details of the presentation task.
      + The instructor enters the title and optionally a description and an exercise of the course.
      + The system presents the three grading methods with a short explanation of each.
      + The instructor selects a grading method.
      + For the score method, the system asks for the maximum number of points. For the rubric method, it asks for the criteria. For the pass/fail method, it skips this step.
      + The instructor enters the maximum number of points or defines the criteria with their names, descriptions, weights, and rating scales.
      + For the rubric method, the system shows the total weight of the criteria and indicates whether it reaches 100~%.
      + The instructor saves the presentation task.
      + The system creates the presentation task and lists it in the course.
    ],
    [*Entry condition*], [The instructor belongs to a course in which the presentation assessment feature is enabled.],
    [*Exit condition*], [The presentation task exists with a fixed grading method, and instructors and tutors can schedule presentations for it.],
    [*Exceptions*], [If the weights of the criteria do not sum up to 100~%, the system rejects the presentation task and explains the reason.],
    [*Quality requirements*], [QA1, QA2, QA3],
  ),
  caption: [Use case Create Presentation Task],
) <uc-create>

#figure(
  table(
    columns: (auto, 1fr),
    align: (left + top, left + top),
    [*Use case name*], [Assess Presentation],
    [*Participating actors*], [Tutor],
    [*Flow of events*], [
      + The tutor opens the presentation of a student within a presentation task.
      + The system shows the date, the language, and the mode of the presentation, together with the input for the result in the form of the grading method.
      + The tutor enters the pass/fail decision, the points, or one rating level per criterion with an optional comment, and adds a general remark as feedback.
      + For the rubric method, the system previews the rubric score while the tutor selects the rating levels.
      + The tutor saves the assessment.
      + The system stores the result and the feedback, calculates the rubric score, and records the tutor as the assessor.
    ],
    [*Entry condition*], [The presentation task exists, and the presentation of the student is scheduled or the tutor schedules it in the same step.],
    [*Exit condition*], [The presentation is assessed, and its result appears in the overview of the course.],
    [*Exceptions*], [
      - If the points exceed the maximum or a criterion has no rating level, the system rejects the assessment and explains the reason.
      - If the presentation has not taken place yet, the system rejects the assessment and explains the reason.
      - If another user changed the presentation task in the meantime, the system rejects the assessment and asks the tutor to reload it.
    ],
    [*Quality requirements*], [QA1, QA3, QA4],
  ),
  caption: [Use case Assess Presentation],
) <uc-assess>


=== Analysis Object Model

@analysis-object-model shows the analysis object model of the presentation assessment feature. It describes the concepts of the application domain, their attributes, and the operations that the use cases require @bruegge:2010:ObjectorientedSoftwareEngineering. Course, exercise, and user are existing concepts of the learning platform, and the model shows only the attributes and operations that the presentation assessment feature adds to them. The colors distinguish new concepts from the existing concept that the feature extends, the course, and from existing concepts that remain unchanged.

#figure(
  analysis-object-model,
  caption: [Analysis object model of the presentation assessment feature. The feature adds the presentation task, the presentation, and the concepts of the rubric to the existing course, exercise, and user],
) <analysis-object-model>

A presentation task belongs to one course and optionally refers to one exercise. Its grading method is pass/fail, score, or rubric, and the maximum number of points applies only to the score method. For the rubric method, the presentation task holds a set of criteria, each with a name, a description, a weight, and a rating scale. The scale determines the number of rating levels of a criterion, currently three or five, and each rating level can carry a description. Three, four, and five are the most common numbers of rating levels in rubrics from studies in higher education @brookhart:2018:AppropriateCriteriaKey. The two scales offer a coarse and a finer distinction and both have a middle level. Instructors cannot define their own rating scales yet, but a future version should allow this.

A presentation is the delivery of a presentation task by one student. It holds the date, the language, the mode, and either the location or the meeting link. Depending on the grading method, the result is a pass/fail decision, a number of points, or a rubric score, and the remark holds the written feedback. For a rubric, the presentation holds one rating per criterion, which selects a rating level and can carry a comment. Each presentation refers to the user who assessed it and, if another user changed the result afterwards, to this user as well.

The operations correspond to the use cases of @use-case-diagram. The operation update() changes a presentation task, including its rubric: before the first assessment, an instructor can replace the rubric completely, and afterwards only the texts and weights of its criteria. After a change of the weights, recalculateScores() updates the rubric scores of all assessed presentations. The operation grade() records the ratings of a presentation and uses calculateScore() to derive the rubric score from the weights of the criteria and the selected rating levels. The operation getStatistics() of the course provides the overview of all presentations and their assessment status. In the implementation, services instead of the domain objects provide these operations, as @architecture describes.

Each criterion contributes its weight in proportion to the selected rating level. For a rubric with $m$ criteria, let $w_i$ be the weight of criterion $i$ in percent, $n_i$ the number of its rating levels, and $l_i$ the selected rating level, numbered from $0$ for the lowest to $n_i - 1$ for the highest. The rubric score $s$ in percent is
$ s = sum_(i=1)^m w_i dot l_i / (n_i - 1), quad "where" sum_(i=1)^m w_i = 100. $
The lowest rating level thus contributes nothing and the highest rating level the full weight of a criterion. For example, a rubric with two criteria weighted 60~% and 40~%, with five and three rating levels, yields a score of $60 dot 3/4 + 40 dot 1/2 = 65$~% if the assessor selects the fourth level of the first criterion and the second level of the second criterion. The system rounds only the final score, to the number of decimal places that the course defines.

=== Dynamic Model

The dynamic model describes the behavior of the presentation assessment feature @bruegge:2010:ObjectorientedSoftwareEngineering. @activity-diagram shows the presentation assessment workflow as an activity diagram of the Unified Modeling Language (UML).

#figure(
  activity-diagram,
  caption: [Presentation assessment workflow from the configuration by the instructor to the result for the student. Grey activities correspond to requirements that the feature does not fulfill yet or fulfills only partially],
) <activity-diagram>

An instructor starts the workflow with the details of a presentation task and selects its grading method. Depending on the grading method, the instructor defines the maximum number of points or the rubric, while the pass/fail method requires no further configuration. A tutor then schedules the presentation of a student. The student optionally submits material, such as slides, and delivers the presentation, and the tutor assesses it during or after the delivery. For the rubric method, the system calculates the rubric score from the selected rating levels. Finally, the student views the result and the feedback. The feature does not support the submission of material yet and shows students only the result without the feedback (FR9, FR15).

The workflow spans three roles, and the order of their activities matters: a tutor can assess a presentation only after an instructor has configured the presentation task, and a student can view a result only after the assessment. Instructors can perform all activities of tutors, which @use-case-diagram expresses as a generalization of the actor tutor.

=== User Interface

This subsection presents the user interface of the presentation assessment feature and the transitions between its views. @ui-student shows a mockup of the complete student view, of which the feature currently provides the list of presentations with their results.

#figure(
  image("/figures/screenshots/overview.png", width: 100%),
  caption: [Overview of all presentations of a course with their status, result, and assessor],
) <ui-overview>

Instructors and tutors reach the presentation assessment feature through the entry "Presentations" in the navigation of the course (@ui-overview). The sidebar groups the presentation tasks into standalone presentations and presentations linked to an exercise, and the entry "Overall overview" lists the presentations of all presentation tasks. Counters above the table show the total number of presentations and how many of them are assessed or pending. The table shows the presenter, the presentation task, the date, the status, the result in the form of the grading method, and the assessor of each presentation, and tutors can search and filter it (FR14). The view follows the layout of other management views of the learning platform, such as the sidebar and the table, so that instructors and tutors can rely on familiar interaction patterns (QA1).

#figure(
  grid(
    columns: 2,
    column-gutter: 1em,
    align: top,
    [#image("/figures/screenshots/create-method.png") (a) Grading method],
    [#image("/figures/screenshots/create-rubric.png") (b) Rubric configuration],
  ),
  caption: [Creation of a presentation task with the rubric method. The instructor selects the grading method (a) and then defines the weighted criteria of the rubric (b)],
) <ui-create>

The button "Create Presentation" opens a dialog that guides an instructor through three steps: the details, the grading method, which the dialog calls "Assessment method", and the configuration (@ui-create). In the first step, the instructor enters the title, the description and optionally links an exercise (FR1, FR2). In the second step, the instructor selects one of the three grading methods, each with a short explanation (FR3). The third step depends on the grading method: for the score method, the instructor enters the maximum number of points (FR4), and for the rubric method, the instructor defines the criteria with their names, descriptions, weights, and rating scales (FR5). The pass/fail method skips this step.

The dialog asks only for the information that the selected grading method requires (QA2). For the rubric, a bar above the criteria shows the total weight and indicates whether the weights sum up to 100~% before the instructor saves it (QA3). Instructors can export a rubric as a template and import it into another presentation task.

#figure(
  image("/figures/screenshots/assess.png", width: 80%),
  caption: [Assessment of a presentation with a rubric. The system calculates the overall result from the selected rating levels],
) <ui-assess>

The button "Enter Grade" in the view of a presentation task opens the dialog of a new presentation, which combines the scheduling and the assessment (@ui-assess). The upper part holds the presenter, the date, the language, and the mode, together with the location or the meeting link (FR8). The lower part depends on the grading method and holds the pass/fail decision, the points, or one rating level per criterion with an optional comment (FR10). The dialog records the assessor: tutors assess as themselves, whereas instructors can select another assessor (FR13). For the rubric method, the dialog previews the rubric score while the assessor selects the rating levels (FR11). A general remark holds the written feedback for the student. A tutor can schedule a presentation first and assess it later in the same dialog, or schedule and assess it in one step after the presentation has taken place.

#figure(
  image("/figures/screenshots/student-view-mockup.png", width: 100%),
  caption: [Mockup of the complete student view with the list of presentations and the details of the selected presentation],
) <ui-student>

@ui-student shows the mockup of the student view. The entry "Presentations" in the course lists the presentations of a student with their dates and status, and the student can filter them by upcoming and assessed presentations. The detail view shows the date, the time, the mode, and the language of a presentation, together with the meeting link for online presentations. After the assessment, it shows the result and the feedback, including the selected rating level and the comment for each criterion (FR15). The student can upload material for the presentation, such as slides (FR9). The view mirrors the overview of instructors and tutors, so that both sides use the same structure and terms.
