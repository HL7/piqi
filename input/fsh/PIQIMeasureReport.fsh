Alias: $PIQIResultGroup = http://hl7.org/xprod/ig/uv/piqi/CodeSystem/piqi-result-group
Alias: $MeasurePopulation = http://terminology.hl7.org/CodeSystem/measure-population
Alias: $UCUM = http://unitsofmeasure.org

CodeSystem: PIQIResultGroup
Id: piqi-result-group
Title: "PIQI Result Group"
Description: "Identifies the scope of a PIQI score in a MeasureReport."
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #message "Message" "Score for the entire evaluated message."
* #data-class "Data class" "Score for one data class in the evaluated message."

Invariant: piqi-nonnegative
Description: "The value must not be negative"
Severity: #error
Expression: "$this >= 0"

Invariant: piqi-percent
Description: "A PIQI percentage is a whole number between 0 and 100"
Severity: #error
Expression: "value.exists() and value >= 0 and value <= 100 and value = value.toInteger()"

Invariant: piqi-report-complete
Description: "A complete report includes the message result and scoring metadata; an error report does not include scores"
Severity: #error
Expression: "(status = 'complete' or status = 'error') and (status = 'complete' implies (group.where(code.coding.where(system = 'http://hl7.org/xprod/ig/uv/piqi/CodeSystem/piqi-result-group' and code = 'message').exists()).count() = 1 and date.exists() and extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-channel').exists() and extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-provider-id').exists() and extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-source-id').exists() and extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-rubric-name').exists() and extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-message-id').exists())) and (status = 'error' implies group.empty())"

Extension: PIQIElapsedTime
Id: piqi-elapsed-time
Title: "PIQI Scoring Elapsed Time"
Description: "Elapsed time in milliseconds for the evaluation run."
Context: MeasureReport
* value[x] 1..1
* value[x] only unsignedInt

Extension: PIQIChannel
Id: piqi-channel
Title: "PIQI Channel Mnemonic"
Description: "Mnemonic of the channel through which the message was submitted."
Context: MeasureReport
* value[x] 1..1
* value[x] only string

Extension: PIQIProviderId
Id: piqi-provider-id
Title: "PIQI Data Provider Identifier"
Description: "Identifier of the organization or system that provided the data, not necessarily the report's FHIR reporter."
Context: MeasureReport
* value[x] 1..1
* value[x] only string

Extension: PIQISourceId
Id: piqi-source-id
Title: "PIQI Data Source Identifier"
Description: "Identifier of the source or feed from which the message came."
Context: MeasureReport
* value[x] 1..1
* value[x] only string

Extension: PIQIRubricName
Id: piqi-rubric-name
Title: "PIQI Evaluation Rubric Name"
Description: "Name of the non-FHIR rubric used for the evaluation."
Context: MeasureReport, OperationOutcome
* value[x] 1..1
* value[x] only string

Extension: PIQIMessageId
Id: piqi-message-id
Title: "PIQI Message Identifier"
Description: "Identifier of the evaluated message, not the identifier of the MeasureReport or OperationOutcome."
Context: MeasureReport, OperationOutcome
* value[x] 1..1
* value[x] only string

Extension: PIQIDataClassName
Id: piqi-data-class-name
Title: "PIQI Data Class Name"
Description: "Name of the data class."
Context: MeasureReport.group
* value[x] 1..1
* value[x] only string

Extension: PIQIInstanceCount
Id: piqi-instance-count
Title: "PIQI Data Class Instance Count"
Description: "Number of instances of this data class found in the message."
Context: MeasureReport.group
* value[x] 1..1
* value[x] only unsignedInt

Extension: PIQICriticalFailureCount
Id: piqi-critical-failure-count
Title: "PIQI Critical Failure Count"
Description: "Number of failed evaluations flagged as critical."
Context: MeasureReport.group
* value[x] 1..1
* value[x] only unsignedInt

Extension: PIQIWeightedNumerator
Id: piqi-weighted-numerator
Title: "PIQI Weighted Numerator"
Description: "Numerator after applying criterion weights."
Context: MeasureReport.group
* value[x] 1..1
* value[x] only decimal
* valueDecimal obeys piqi-nonnegative

Extension: PIQIWeightedDenominator
Id: piqi-weighted-denominator
Title: "PIQI Weighted Denominator"
Description: "Denominator after applying criterion weights."
Context: MeasureReport.group
* value[x] 1..1
* value[x] only decimal
* valueDecimal obeys piqi-nonnegative

Extension: PIQIWeightedScore
Id: piqi-weighted-score
Title: "PIQI Weighted Score"
Description: "Rounded weighted PIQI score as a whole-number percentage from 0 to 100."
Context: MeasureReport.group
* value[x] 1..1
* value[x] only unsignedInt
* valueUnsignedInt ^maxValueUnsignedInt = 100

Extension: PIQIInformationalResult
Id: piqi-informational-result
Title: "PIQI Informational Result"
Description: "Non-scoring criterion evaluation details for a data class."
Context: MeasureReport
* extension contains dataClassName 1..1 and evaluation 0..*
* extension[dataClassName].value[x] 1..1
* extension[dataClassName].value[x] only string
* extension[evaluation].extension contains entityName 1..1 and evaluationName 1..1 and instanceCount 1..1 and numerator 1..1 and denominator 1..1
* extension[evaluation].extension[entityName].value[x] 1..1
* extension[evaluation].extension[entityName].value[x] only string
* extension[evaluation].extension[evaluationName].value[x] 1..1
* extension[evaluation].extension[evaluationName].value[x] only string
* extension[evaluation].extension[instanceCount].value[x] 1..1
* extension[evaluation].extension[instanceCount].value[x] only unsignedInt
* extension[evaluation].extension[numerator].value[x] 1..1
* extension[evaluation].extension[numerator].value[x] only unsignedInt
* extension[evaluation].extension[denominator].value[x] 1..1
* extension[evaluation].extension[denominator].value[x] only unsignedInt

Extension: PIQIDetectionResult
Id: piqi-detection-result
Title: "PIQI Detection Result"
Description: "One detection result encoded as a JSON object in a string. Its properties are not yet specified by the PIQI score schema."
Context: MeasureReport
* value[x] 1..1
* value[x] only string

Extension: PIQIPlausibilityResult
Id: piqi-plausibility-result
Title: "PIQI Plausibility Result"
Description: "One plausibility result encoded as a JSON object in a string. Its properties are not yet specified by the PIQI score schema."
Context: MeasureReport
* value[x] 1..1
* value[x] only string

Extension: PIQIFindings
Id: piqi-findings
Title: "PIQI Findings"
Description: "Reference to the PIQI OperationOutcome containing findings from the same completed evaluation as this report."
Context: MeasureReport
* value[x] 1..1
* value[x] only Reference(PIQIOperationOutcome)

Profile: PIQIMeasureReport
Parent: MeasureReport
Id: piqi-measure-report
Title: "PIQI MeasureReport"
Description: "An R4 MeasureReport describing the quality evaluation of one message against a PIQI rubric. A complete report contains an overall message result and may include separate results for data classes in that message. The referenced FHIR Measure defines the interpretation of the reported groups and populations; the PIQI rubric itself is not a FHIR Measure."
* ^status = #draft
* status from http://hl7.org/fhir/ValueSet/measure-report-status (required)
* type = #summary
* measure ^short = "FHIR Measure defining the report interpretation, not the PIQI rubric"
* period ^short = "Reporting period supplied by the reporting system"
* date ^short = "Processing date and time (processDate)"
* obeys piqi-report-complete
* extension contains
    PIQIElapsedTime named elapsedTime 1..1 and
    PIQIChannel named channel 0..1 and
    PIQIProviderId named providerId 0..1 and
    PIQISourceId named sourceId 0..1 and
    PIQIRubricName named rubricName 0..1 and
    PIQIMessageId named messageId 0..1 and
    PIQIInformationalResult named informationalResult 0..* and
    PIQIDetectionResult named detectionResult 0..* and
    PIQIPlausibilityResult named plausibilityResult 0..* and
    PIQIFindings named findings 0..1
* group ^slicing.discriminator.type = #pattern
* group ^slicing.discriminator.path = "code"
* group ^slicing.rules = #closed
* group contains message 0..1 and dataClass 0..*
* group[message] ^short = "Overall result for the evaluated message"
* group[message] ^definition = "The overall score and supporting counts for the evaluated message, across the applicable criterion evaluations. Required when the report status is complete."
* group[dataClass] ^short = "Optional result for a data class in the message"
* group[dataClass] ^definition = "A score and supporting counts for criterion evaluations within a named data class in the same message. A report may omit data-class results or include multiple data-class groups. Each group identifies its data class and instance count and reports the score, numerator, denominator, weighted results, and critical failure count for that data class. These results use separate MeasureReport groups, not a prescribed data-class stratifier."
* group.code 1..1
* group.extension contains
    PIQICriticalFailureCount named criticalFailureCount 1..1 and
    PIQIWeightedNumerator named weightedNumerator 1..1 and
    PIQIWeightedDenominator named weightedDenominator 1..1 and
    PIQIWeightedScore named weightedScore 1..1
* group.measureScore 1..1
* group.measureScore obeys piqi-percent
* group.measureScore.comparator 0..0
* group.measureScore.system 1..1
* group.measureScore.system = $UCUM
* group.measureScore.code 1..1
* group.measureScore.code = #%
* group.population ^slicing.discriminator.type = #pattern
* group.population ^slicing.discriminator.path = "code"
* group.population ^slicing.rules = #closed
* group.population contains numerator 1..1 and denominator 1..1
* group.population.code 1..1
* group.population.count 1..1
* group.population.count obeys piqi-nonnegative
* group.population[numerator].code = $MeasurePopulation#numerator
* group.population[denominator].code = $MeasurePopulation#denominator
* group[message].code = $PIQIResultGroup#message
* group[dataClass].code = $PIQIResultGroup#data-class
* group[dataClass].extension contains PIQIDataClassName named dataClassName 1..1 and PIQIInstanceCount named instanceCount 1..1

RuleSet: PIQIExampleCriterion(index, label, passed, score)
* group[message].stratifier[0].stratum[{index}].value.text = "{label}"
* group[message].stratifier[0].stratum[{index}].measureScore = {score} '%'
* group[message].stratifier[0].stratum[{index}].population[0].code = $MeasurePopulation#numerator
* group[message].stratifier[0].stratum[{index}].population[0].count = {passed}
* group[message].stratifier[0].stratum[{index}].population[1].code = $MeasurePopulation#denominator
* group[message].stratifier[0].stratum[{index}].population[1].count = 1

RuleSet: PIQIExampleDimension(index, label, numerator, denominator, score)
* group[message].stratifier[1].stratum[{index}].value.text = "{label}"
* group[message].stratifier[1].stratum[{index}].measureScore = {score} '%'
* group[message].stratifier[1].stratum[{index}].population[0].code = $MeasurePopulation#numerator
* group[message].stratifier[1].stratum[{index}].population[0].count = {numerator}
* group[message].stratifier[1].stratum[{index}].population[1].code = $MeasurePopulation#denominator
* group[message].stratifier[1].stratum[{index}].population[1].count = {denominator}

Instance: piqi-measure-report-example
InstanceOf: PIQIMeasureReport
Title: "Example PIQI Laboratory MeasureReport"
Description: "A laboratory message evaluation with criterion and data-quality dimension breakdowns. Some metadata and weighted values are illustrative assumptions; see the FHIR Artifacts page."
Usage: #example
* status = #complete
* type = #summary
* measure = "http://example.org/fhir/Measure/piqi-message-quality"
* period.start = "2026-12-14T14:56:54.067Z"
* period.end = "2026-12-14T14:56:54.067Z"
* date = "2026-12-14T14:56:54.067Z"
* extension[elapsedTime].valueUnsignedInt = 125
* extension[channel].valueString = "EXAMPLE_LAB"
* extension[providerId].valueString = "Example Provider"
* extension[sourceId].valueString = "Example Laboratory Feed"
* extension[rubricName].valueString = "Simple Lab Observation Rubric"
* extension[messageId].valueString = "example-lab-message"
* extension[findings].valueReference = Reference(piqi-operation-outcome-clean-example)
* group[message].id = "overall"
* group[message].code = $PIQIResultGroup#message
* group[message].population[numerator].code = $MeasurePopulation#numerator
* group[message].population[numerator].count = 10
* group[message].population[denominator].code = $MeasurePopulation#denominator
* group[message].population[denominator].count = 10
* group[message].measureScore = 100 '%'
* group[message].extension[criticalFailureCount].valueUnsignedInt = 0
* group[message].extension[weightedNumerator].valueDecimal = 10
* group[message].extension[weightedDenominator].valueDecimal = 10
* group[message].extension[weightedScore].valueUnsignedInt = 100
* group[message].stratifier[0].code[0].text = "Rubric criteria (model PAT_CLINICAL_V1_EXAMPLE_LAB_SUBSET)"
* insert PIQIExampleCriterion(0, c1 - Lab test present, 1, 100)
* insert PIQIExampleCriterion(1, c2 - Lab test has a LOINC code, 1, 100)
* insert PIQIExampleCriterion(2, c3 - LOINC code is expected: glucose, 1, 100)
* insert PIQIExampleCriterion(3, c4 - Reference range present, 1, 100)
* insert PIQIExampleCriterion(4, c5 - Reference range is valid, 1, 100)
* insert PIQIExampleCriterion(5, c6 - Performed date is a valid date, 1, 100)
* insert PIQIExampleCriterion(6, c7 - Result value present, 1, 100)
* insert PIQIExampleCriterion(7, c8 - Result value is numeric, 1, 100)
* insert PIQIExampleCriterion(8, c9 - Result unit present, 1, 100)
* insert PIQIExampleCriterion(9, c10 - Result unit is from UCUM, 1, 100)
* group[message].stratifier[1].code[0].text = "Healthcare Data Quality Taxonomy (HDQT) dimension"
* insert PIQIExampleDimension(0, Availability.Unpopulated, 4, 4, 100)
* insert PIQIExampleDimension(1, Conformance.Incompatible, 2, 2, 100)
* insert PIQIExampleDimension(2, Conformance.InvalidMember, 1, 1, 100)
* insert PIQIExampleDimension(3, Accuracy.InvalidValue, 3, 3, 100)

Instance: piqi-measure-report-partial-example
InstanceOf: PIQIMeasureReport
Title: "Example PIQI Laboratory MeasureReport with Failures"
Description: "A laboratory message evaluation with seven of ten criteria passing. The missing run metadata and critical failure count are illustrative; see the FHIR Artifacts page."
Usage: #example
* status = #complete
* type = #summary
* measure = "http://example.org/fhir/Measure/piqi-message-quality"
* period.start = "2026-12-14T15:35:03.318Z"
* period.end = "2026-12-14T15:35:03.318Z"
* date = "2026-12-14T15:35:03.318Z"
* extension[elapsedTime].valueUnsignedInt = 125
* extension[channel].valueString = "EXAMPLE_LAB"
* extension[providerId].valueString = "Example Provider"
* extension[sourceId].valueString = "Example Laboratory Feed"
* extension[rubricName].valueString = "Simple Lab Observation Rubric"
* extension[messageId].valueString = "example-lab-message-with-failures"
* extension[findings].valueReference = Reference(piqi-operation-outcome-example)
* group[message].id = "overall"
* group[message].code = $PIQIResultGroup#message
* group[message].population[numerator].code = $MeasurePopulation#numerator
* group[message].population[numerator].count = 7
* group[message].population[denominator].code = $MeasurePopulation#denominator
* group[message].population[denominator].count = 10
* group[message].measureScore = 70 '%'
* group[message].extension[criticalFailureCount].valueUnsignedInt = 0
* group[message].extension[weightedNumerator].valueDecimal = 7
* group[message].extension[weightedDenominator].valueDecimal = 10
* group[message].extension[weightedScore].valueUnsignedInt = 70
* group[message].stratifier[0].code[0].text = "Rubric criteria (model PAT_CLINICAL_V1_EXAMPLE_LAB_SUBSET)"
* insert PIQIExampleCriterion(0, c1 - Lab test present, 1, 100)
* insert PIQIExampleCriterion(1, c2 - Lab test has a LOINC code, 1, 100)
* insert PIQIExampleCriterion(2, c3 - LOINC code is expected: glucose, 1, 100)
* insert PIQIExampleCriterion(3, c4 - Reference range present, 0, 0)
* insert PIQIExampleCriterion(4, c5 - Reference range is valid, 0, 0)
* insert PIQIExampleCriterion(5, c6 - Performed date is a valid date, 0, 0)
* insert PIQIExampleCriterion(6, c7 - Result value present, 1, 100)
* insert PIQIExampleCriterion(7, c8 - Result value is numeric, 1, 100)
* insert PIQIExampleCriterion(8, c9 - Result unit present, 1, 100)
* insert PIQIExampleCriterion(9, c10 - Result unit is from UCUM, 1, 100)
* group[message].stratifier[1].code[0].text = "Healthcare Data Quality Taxonomy (HDQT) dimension"
* insert PIQIExampleDimension(0, Availability.Unpopulated, 3, 4, 75)
* insert PIQIExampleDimension(1, Conformance.Incompatible, 2, 2, 100)
* insert PIQIExampleDimension(2, Conformance.InvalidMember, 1, 1, 100)
* insert PIQIExampleDimension(3, Accuracy.InvalidValue, 1, 3, 33.33)

Instance: piqi-measure-report-error-example
InstanceOf: PIQIMeasureReport
Title: "Example Unsuccessful PIQI MeasureReport"
Description: "An unsuccessful evaluation without score groups."
Usage: #example
* status = #error
* type = #summary
* measure = "http://example.org/fhir/Measure/piqi-message-quality"
* period.start = "2026-07-01"
* period.end = "2026-07-31"
* extension[elapsedTime].valueUnsignedInt = 0
