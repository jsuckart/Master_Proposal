#import "/utils/todo.typ": TODO
#import "/utils/titled.typ": titled, blank-line

= Architecture <architecture>
This chapter describes how the presentation assessment feature maps the concepts of the application domain from @requirements to the solution domain. It follows the system design approach by Bruegge and Dutoit @bruegge:2010:ObjectorientedSoftwareEngineering. The chapter first gives an overview of the architecture and derives the design goals from the quality attributes and constraints. It then describes the subsystem decomposition, the persistent data management, the access control, the global software control, and the boundary conditions.

== Overview
Artemis follows a client-server architecture: an Angular web client runs in the browser and communicates through a Representational State Transfer (REST) interface with a Spring Boot application server, which stores its data in a relational database. The presentation assessment feature extends this architecture without adding hardware or separately running software components. It extends the existing server, client, and database, so this chapter omits a separate hardware/software mapping.

On the server, the feature belongs to the assessment module of Artemis, which contains the existing functionality for results and feedback. On the client, a separate presentation module provides the user interface within the course management for instructors and tutors and within the course overview for students. Two settings control the availability of the feature: administrators activate it for the whole Artemis instance, and each course enables it separately.

== Design Goals
The design goals (DG) follow the quality attributes and constraints of @requirements @bruegge:2010:ObjectorientedSoftwareEngineering. Their order reflects their priority. The thesis targets an intuitive presentation assessment workflow, so the goals that shape the interaction of instructors and tutors with the feature come first: consistency with Artemis and guided input. Consistent results and access control follow, because results document the performance of students and must remain correct and protected. Response time and extensibility come last: the feature needs to work in large courses, but the design of the workflow should not depend on future grading methods.

#titled[DG1: Stay consistent with Artemis.] The feature reuses the user interface components, layouts, and terminology of Artemis, so that instructors and tutors who know the platform need no additional training. Its views follow existing patterns of the course management, such as tables with filters and dialogs for creating and editing entries.

#titled[DG2: Guide and validate every input.] The client guides instructors step by step through the configuration of a presentation task, shows only the fields that the selected grading method requires, and validates inputs immediately. The server repeats every validation, such as the sum of the criterion weights or the maximum points, because requests can also reach the server without the client.

#titled[DG3: Keep results consistent.] Results never contradict the configuration of their presentation task. The grading method stays fixed after creation, the maximum points cannot fall below an existing result, and once an assessor has assessed a presentation with the rubric, instructors can change only the texts and weights of the rubric. If the weights change, the server recalculates all rubric scores. Each presentation task carries a version number, which every change to an existing presentation task or its presentations, except its deletion, increments. The server rejects a change if another change has modified the presentation task while the server validated it. This goal takes priority over flexibility, because instructors cannot restructure a rubric in use.

#titled[DG4: Restrict actions to roles.] Every endpoint of the server checks the course role of the user before it executes an action. @access-control describes the permissions of each role.

#titled[DG5: Respond quickly in large courses.] The server filters, sorts, and pages the overview of all presentations and calculates its statistics in a separate query, so the client never loads all presentations of a course at once. This moves query logic to the server, but it limits the transferred data to at most 100 rows per page, regardless of the course size.

#titled[DG6: Share one workflow across grading methods.] All grading methods use the same steps for configuration, scheduling, assessment, and monitoring. Each grading method stores its result in a field of its own instead of a generic result model. A further grading method requires changes in several layers, from the database to the display of the result.

#blank-line
Overall, the design favors a predictable workflow over flexibility. Instructors and tutors meet familiar patterns and immediate validation, and results remain consistent with their configuration, even if a presentation task changes. The price of this prioritization is a fixed rubric structure after the first assessment and additional effort for future grading methods.

== Subsystem Decomposition
@subsystem-decomposition shows how the presentation assessment feature decomposes into subsystems, following the approach of Bruegge and Dutoit @bruegge:2010:ObjectorientedSoftwareEngineering.

#figure(
  image("/figures/subsystem_decomposition.svg", width: 100%),
  caption: [Subsystem decomposition of the presentation assessment feature. The new subsystems on the client and the server extend three existing subsystems of Artemis],
) <subsystem-decomposition>

All four client subsystems use the Presentation API, the application programming interface (API) of the server. Presentation Overview shows the presentation tasks of a course, the overview of all presentations with its statistics, and the result of each presentation. Task Configuration guides instructors step by step through creating and editing a presentation task, including the definition of a rubric. Scheduling and Assessment combines the scheduling of a presentation and its assessment in one dialog and offers one rating per criterion for a rubric. Student View lists the presentations of a student with their results.

Presentation Management provides the Presentation API. It creates, changes, and deletes presentation tasks and presentations, validates every request, and checks the version of the presentation task before it stores a change. For students, it returns only their own presentations. For all tasks that concern the rubric, it uses Rubric Management through the Rubric Handling interface. Rubric Management validates the criteria and weights of a rubric, restricts changes to texts and weights once an assessor has assessed a presentation with the rubric, and calculates the score of a rubric assessment from the weighted rating levels. If the weights change, it recalculates the scores of all assessed presentations. The figure omits one direct use of Rubric Management by the client: the overview and the assessment dialog load the rubric of a presentation task directly from it to display the criteria and rating levels.

Presentation Management uses three existing subsystems of Artemis. Course Management provides the settings of a course, which the feature extends with the setting that enables presentation assessments. Exercise Management finds the exercises of a course that a presentation task can link to, and User Management finds the students who can deliver a presentation and the course members who can assess it. The feature extends both with additional queries. Both new server subsystems store their data in the relational database of Artemis.

== Persistent Data Management
The presentation assessment feature keeps all of its data in the relational database that Artemis already uses. @persistent-data shows the entities that the feature adds or changes, together with the existing entities they reference. Artemis maps each entity to a table, and database migrations create and change these tables. PresentationAssessment stores a presentation task and PresentationAssessmentInstance a presentation, and three further entities store the criteria, rating levels, and ratings of a rubric.

#figure(
  image("/figures/persistent_data_management.svg", width: 100%),
  caption: [Persistent entities of the presentation assessment feature. The feature adds entities for presentation tasks, presentations, and rubrics and extends the configuration of a course],
) <persistent-data>

Each presentation stores its result in the attribute of its grading method: passed for pass/fail, resultPoints for the score method, and rubricScore for a rubric. The other two attributes remain empty. The version of a presentation task detects concurrent changes, as DG3 describes. A further unique index ensures that each student has at most one presentation per presentation task. The references to the assessor and to the person who last changed the result are optional.

The rubric of a presentation task consists of three entities in separate tables instead of a single column with a structured document. Separate tables allow the database to enforce the structure of a rubric: unique indexes keep the positions of criteria and rating levels distinct and allow at most one rating per criterion and presentation. The position preserves the order that the instructor defines. The grading method and the rating scale are enumerations, which the database stores as text in a column of the presentation task and the criterion. The number of rating levels follows from the scale and is not stored.

The database removes dependent data itself through its foreign keys, and the compositions in @persistent-data mark these dependencies. Deleting a course deletes its presentation tasks, deleting a presentation task deletes its presentations and its rubric, and deleting a presentation deletes its ratings. The server therefore deletes only the presentation task or the presentation itself and leaves the dependent rows to the database. Deleting an exercise removes only the link, so that the presentation task remains in the course as a standalone presentation task.

== Access Control <access-control>
The presentation assessment feature reuses the course roles of Artemis instead of defining roles of its own. A course distinguishes students, tutors, editors, and instructors, and each role includes the permissions of the roles before it. @access-matrix shows the access matrix of the feature, which lists the operations that each role may perform on presentation tasks and presentations @bruegge:2010:ObjectorientedSoftwareEngineering.

#figure(
  table(
    columns: 5,
    align: (left, center, center, center, center),
    table.header([*Operation*], [*Student*], [*Tutor*], [*Editor*], [*Instructor*]),
    [View presentation tasks and rubrics], [–], [✓], [✓], [✓],
    [Create and edit presentation tasks], [–], [–], [✓], [✓],
    [Delete presentation tasks], [–], [–], [–], [✓],
    [View the overview and statistics], [–], [✓], [✓], [✓],
    [Schedule and assess presentations], [–], [✓], [✓], [✓],
    [Delete presentations], [–], [–], [✓], [✓],
    [Edit or delete presentations assessed by others], [–], [–], [–], [✓],
    [View own presentations and results], [✓], [✓], [✓], [✓],
  ),
  caption: [Access matrix of the presentation assessment feature],
) <access-matrix>

Every endpoint of the server declares the minimum course role it requires, and the server checks this role before the endpoint executes. On every request, the server checks that the course enables presentation assessments and that the requested presentation task and presentation belong to the course of the request. A tutor of one course therefore cannot read or change presentations of another course, even with a valid identifier. Existing assessments have an additional protection: tutors and editors can neither edit nor delete a presentation that another person assessed, whereas instructors can. Students access only their own presentations. The matrix refines the roles of the quality attribute on access. Artemis divides the configuration of a course between editors and instructors: editors create and edit presentation tasks, and only instructors delete them.

== Global Software Control
The presentation assessment feature follows the request-driven control flow of Artemis. The client reacts to the actions of a user and sends a request to the server, which processes it and returns the result. Every change to a presentation task or a presentation therefore starts with an action of an instructor or tutor, and no background process of the feature changes presentation data on its own.

The server processes changes to an existing presentation task and its presentations in two steps. It first reads the presentation task with its version and validates the request. For an assessment, it calculates the result, for example the score of a rubric assessment. It then writes all changes in one short transaction, which stores them only if the presentation task still has the version that the server read, and increments the version. If another request has changed the presentation task in the meantime, the transaction stores nothing, and the user receives the request to reload the page. Validation and calculation thus run outside the transaction, so that concurrent requests occupy the database only for the short write. Deleting a presentation task skips the version check, because it removes the presentation task with all of its data.

A tutor can schedule the presentations of several students in one dialog. The server validates all selected students and the shared result once and writes all presentations in one transaction, so that such a batch either succeeds completely or fails as a whole.

== Boundary Conditions
The presentation assessment feature runs within the server and client of Artemis and has no components of its own that start or stop separately. Its boundary conditions therefore concern the events in the lifecycle of Artemis and of a course in which the feature takes part @bruegge:2010:ObjectorientedSoftwareEngineering.

The database migrations of the feature added the new tables and a course setting that defaults to disabled, so that existing courses remained unchanged. The migration that later added the grading methods assigned the score method to all existing presentation tasks, so that existing results kept their meaning. Administrators activate the feature for the whole Artemis instance, and each course enables it separately. Disabling the feature or the course setting hides the feature and rejects its requests, but it keeps all presentation tasks and presentations, so that enabling it again restores the previous state.

Resetting a course deletes all presentations of the course but keeps its presentation tasks, so that instructors can reuse their configuration and rubrics. Deleting a course removes all of its presentation data through the database, as @persistent-data shows. Deleting the account of a student removes all presentations of this student: the feature registers its data with the deletion procedure of Artemis, which counts and deletes these presentations explicitly. The export of personal data contains the presentations of a student across all courses with their date, mode, grading method, result, and general feedback, and for rubric assessments the rating and comment of every criterion.

If a request fails, for example because of an invalid input or a concurrent change, the server stores nothing, because it validates the request before the write and runs every write in one transaction. The user receives a message and can repeat the action, after a concurrent change by reloading the page first.
