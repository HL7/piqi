// The PIQI Score Result format: the JSON output of scoring one message against a PIQI rubric.
// Element names correspond to the JSON property names in piqi-score-schema.json.

Logical: PIQIScoreResult
Id: PIQIScoreResult
Title: "PIQI Score Result"
Description: "The JSON format for the output of a PIQI EvaluationRun: the scored result of running a rubric against one message or payload, including message-level totals, per-data-class scores, and supporting evaluation details."
* ^status = #active
* elapsedTimeInMS 1..1 integer "Scoring elapsed time" "Time taken to score the message, in milliseconds."
* elapsedTimeInMS obeys piqi-nonnegative
* succeeded 1..1 boolean "Scoring succeeded" "Whether the scoring run completed successfully."
* scoringData 1..1 BackboneElement "Scoring data" "Full scoring output for the message; the schema requires this object whether or not succeeded is true."
* scoringData.channelMnemonic 1..1 string "Data channel mnemonic" "Mnemonic of the data channel or pipeline through which the message was submitted."
* scoringData.dataProviderID 1..1 string "Data provider identifier" "Identifier of the organization or system that provided the data."
* scoringData.dataSourceID 1..1 string "Data source identifier" "Identifier of the specific data source or feed from which the message came."
* scoringData.evaluationRubric 1..1 string "Evaluation rubric" "Name of the rubric used to score this message."
* scoringData.messageID 1..1 string "Message identifier" "Identifier of the scored message, typically derived from the source filename."
* scoringData.processDate 1..1 dateTime "Processing date and time" "Timestamp when the message was processed and scored."
* scoringData.dataClassResults 0..* BackboneElement "Data class results" "PIQI scoring rolled up per data class present in the rubric's target model. The JSON array is required and may be empty."
* insert JsonEmptyArrayPresent(scoringData.dataClassResults)
* scoringData.dataClassResults.dataClassName 1..1 string "Data class name" "Name of the data class summarized by this score."
* scoringData.dataClassResults.instanceCount 1..1 integer "Data class instance count" "Number of instances of this data class found in the message; zero means the data class was not present."
* scoringData.dataClassResults.instanceCount obeys piqi-nonnegative
* scoringData.dataClassResults.criticalFailureCount 1..1 integer "Critical failure count" "Number of failed criteria flagged as critical within this data class."
* scoringData.dataClassResults.criticalFailureCount obeys piqi-nonnegative
* scoringData.dataClassResults.denominator 1..1 integer "Applicable evaluation count" "Total number of applicable criterion evaluations within this data class."
* scoringData.dataClassResults.denominator obeys piqi-nonnegative
* scoringData.dataClassResults.numerator 1..1 integer "Passing evaluation count" "Number of applicable criterion evaluations that passed within this data class."
* scoringData.dataClassResults.numerator obeys piqi-nonnegative
* scoringData.dataClassResults.piqiScore 1..1 integer "Unweighted PIQI score" "Unweighted PIQI score for this data class, as a rounded percentage from 0 to 100."
* scoringData.dataClassResults.piqiScore ^minValueInteger = 0
* scoringData.dataClassResults.piqiScore ^maxValueInteger = 100
* scoringData.dataClassResults.weightedDenominator 1..1 decimal "Weighted denominator" "Denominator for this data class after applying criterion scoring weights."
* scoringData.dataClassResults.weightedDenominator obeys piqi-nonnegative
* scoringData.dataClassResults.weightedNumerator 1..1 decimal "Weighted numerator" "Numerator for this data class after applying criterion scoring weights."
* scoringData.dataClassResults.weightedNumerator obeys piqi-nonnegative
* scoringData.dataClassResults.weightedPIQIScore 1..1 integer "Weighted PIQI score" "Weighted PIQI score for this data class, as a rounded percentage from 0 to 100."
* scoringData.dataClassResults.weightedPIQIScore ^minValueInteger = 0
* scoringData.dataClassResults.weightedPIQIScore ^maxValueInteger = 100
* scoringData.informationalResults 0..* BackboneElement "Informational results" "Non-scoring evaluations grouped by data class. The JSON array is required and may be empty."
* insert JsonEmptyArrayPresent(scoringData.informationalResults)
* scoringData.informationalResults.dataClassName 1..1 string "Data class name" "Name of the data class to which these informational evaluations belong."
* scoringData.informationalResults.evaluationList 0..* BackboneElement "Evaluation details" "Criterion-level details for this data class. The JSON array is required and may be empty."
* insert JsonEmptyArrayPresent(scoringData.informationalResults.evaluationList)
* scoringData.informationalResults.evaluationList.entityName 1..1 string "Evaluated entity name" "Display name of the entity or attribute evaluated by the criterion."
* scoringData.informationalResults.evaluationList.evaluationName 1..1 string "Evaluation name" "Display name of the criterion's passing condition."
* scoringData.informationalResults.evaluationList.instanceCount 1..1 integer "Entity instance count" "Number of instances of the entity found in the message."
* scoringData.informationalResults.evaluationList.instanceCount obeys piqi-nonnegative
* scoringData.informationalResults.evaluationList.denominator 1..1 integer "Applicable evaluation count" "Number of applicable evaluations for this criterion."
* scoringData.informationalResults.evaluationList.denominator obeys piqi-nonnegative
* scoringData.informationalResults.evaluationList.numerator 1..1 integer "Passing evaluation count" "Number of applicable evaluations for this criterion that passed."
* scoringData.informationalResults.evaluationList.numerator obeys piqi-nonnegative
* scoringData.detectionResults 0..* BackboneElement "Detection results" "Detection evaluation result objects. The JSON array is required and may be empty; the schema does not yet define the object properties."
* insert JsonEmptyArrayPresent(scoringData.detectionResults)
* scoringData.plausibilityResults 0..* BackboneElement "Plausibility results" "Plausibility evaluation result objects. The JSON array is required and may be empty; the schema does not yet define the object properties."
* insert JsonEmptyArrayPresent(scoringData.plausibilityResults)
* scoringData.messageResults 1..1 BackboneElement "Message results" "Overall score summary for the message."
* scoringData.messageResults.criticalFailureCount 1..1 integer "Critical failure count" "Number of failed criteria flagged as critical."
* scoringData.messageResults.criticalFailureCount obeys piqi-nonnegative
* scoringData.messageResults.denominator 1..1 integer "Applicable evaluation count" "Total number of applicable criterion evaluations."
* scoringData.messageResults.denominator obeys piqi-nonnegative
* scoringData.messageResults.numerator 1..1 integer "Passing evaluation count" "Number of applicable criterion evaluations that passed."
* scoringData.messageResults.numerator obeys piqi-nonnegative
* scoringData.messageResults.piqiScore 1..1 integer "Unweighted PIQI score" "Unweighted PIQI score for the message, as a rounded percentage from 0 to 100."
* scoringData.messageResults.piqiScore ^minValueInteger = 0
* scoringData.messageResults.piqiScore ^maxValueInteger = 100
* scoringData.messageResults.weightedDenominator 1..1 decimal "Weighted denominator" "Denominator after applying criterion scoring weights."
* scoringData.messageResults.weightedDenominator obeys piqi-nonnegative
* scoringData.messageResults.weightedNumerator 1..1 decimal "Weighted numerator" "Numerator after applying criterion scoring weights."
* scoringData.messageResults.weightedNumerator obeys piqi-nonnegative
* scoringData.messageResults.weightedPIQIScore 1..1 integer "Weighted PIQI score" "Weighted PIQI score for the message, as a rounded percentage from 0 to 100."
* scoringData.messageResults.weightedPIQIScore ^minValueInteger = 0
* scoringData.messageResults.weightedPIQIScore ^maxValueInteger = 100
