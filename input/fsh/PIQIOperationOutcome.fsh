// PIQI OperationOutcome: criterion-level findings from evaluating one message against a PIQI rubric.
// Scores are reported in PIQIMeasureReport; this profile explains which evaluations failed and why.

Alias: $PIQIHDQT = http://hl7.org/xprod/ig/uv/piqi/CodeSystem/piqi-hdqt

CodeSystem: PIQIHDQT
Id: piqi-hdqt
Title: "PIQI Healthcare Data Quality Taxonomy (HDQT) Dimensions"
Description: "Dimensions of the PIQI Healthcare Data Quality Taxonomy (HDQT), used to classify why an evaluation failed. Each code has the form Category.Dimension."
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #Availability.Missing "Missing" "An expected element is absent."
* #Availability.Unpopulated "Unpopulated" "An attribute that should have a value is empty or null."
* #Availability.Incomplete "Incomplete" "An element or complex attribute lacks information needed to represent it fully."
* #Accuracy.InvalidFormat "Invalid format" "An attribute is not properly formatted for its expected data type."
* #Accuracy.InvalidValue "Invalid value" "An attribute has a value, but the value does not meet the expectations for that attribute."
* #Accuracy.InvalidGrouping "Invalid grouping" "The combination of attributes in an element or complex attribute is invalid."
* #Conformance.InvalidMember "Invalid member" "A code is not a member of the stated code system or value set."
* #Conformance.Incompatible "Incompatible" "A code comes from a code system or value set other than those the criterion accepts."
* #Conformance.Obsolete "Obsolete" "A concept was not active in its code system or value set at the time of the event."
* #Plausibility.ClinicallyImplausible "Clinically implausible" "An attribute or element is uncertain because of clinical considerations."
* #Plausibility.TemporallyImplausible "Temporally implausible" "An attribute or element is uncertain because of when it occurs in the patient's timeline."
* #Plausibility.SituationallyImplausible "Situationally implausible" "An attribute or element is uncertain because it conflicts with other elements or attributes."

ValueSet: PIQIHDQTVS
Id: piqi-hdqt
Title: "PIQI Healthcare Data Quality Taxonomy (HDQT) Dimensions"
Description: "All dimensions of the PIQI Healthcare Data Quality Taxonomy (HDQT)."
* ^status = #active
* ^experimental = false
* include codes from system PIQIHDQT

Invariant: piqi-scoring-effect-code
Description: "The scoring effect is Scoring, Informational, Plausibility or Detection"
Severity: #error
Expression: "$this in ('Scoring' | 'Informational' | 'Plausibility' | 'Detection')"

Invariant: piqi-finding-dimension
Description: "An issue that reports a finding is classified with an HDQT dimension"
Severity: #error
Expression: "extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-finding').exists() implies details.coding.where(system = 'http://hl7.org/xprod/ig/uv/piqi/CodeSystem/piqi-hdqt').exists()"

Invariant: piqi-finding-not-fatal
Description: "Severity is never fatal, because the evaluation itself completed"
Severity: #error
Expression: "severity != 'fatal'"

Invariant: piqi-finding-severity
Description: "Severity should be error for a critical scoring failure, warning for any other scoring failure, and information for a finding that does not affect the score"
Severity: #warning
Expression: "(extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-finding').where(extension.where(url = 'scoringEffect' and value = 'Scoring').exists().not()).exists() implies severity = 'information') and (extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-finding').where(extension.where(url = 'scoringEffect' and value = 'Scoring').exists() and extension.where(url = 'critical' and value = true).exists()).exists() implies severity = 'error') and (extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-finding').where(extension.where(url = 'scoringEffect' and value = 'Scoring').exists() and extension.where(url = 'critical' and value = false).exists()).exists() implies severity = 'warning')"

Invariant: piqi-outcome-clean
Description: "Every issue reports a finding, unless the outcome is a single information issue stating that there were no findings"
Severity: #error
Expression: "issue.all(extension.where(url = 'http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/piqi-finding').exists()) or (issue.count() = 1 and issue.severity = 'information')"

Extension: PIQIFinding
Id: piqi-finding
Title: "PIQI Finding"
Description: "Identifies the rubric criterion that failed, the PIQI model entity it evaluated, and the SAM that determined the failure."
Context: OperationOutcome.issue
* extension contains
    criterionSequence 0..1 and
    entity 1..1 and
    elementIndex 0..1 and
    sam 1..1 and
    failedPrerequisiteSam 0..1 and
    scoringEffect 1..1 and
    critical 1..1
* extension[criterionSequence] ^short = "Sequence of the criterion in the rubric"
* extension[criterionSequence].value[x] 1..1
* extension[criterionSequence].value[x] only positiveInt
* extension[entity] ^short = "Mnemonic of the model entity evaluated (e.g. LAB_REFRNG)"
* extension[entity].value[x] 1..1
* extension[entity].value[x] only string
* extension[entity].valueString obeys piqi-mnemonic
* extension[elementIndex] ^short = "Which element of the data class failed, counting from 1"
* extension[elementIndex] ^definition = "Position of the element within its data class in the evaluated message, counting from 1. Omit when the criterion evaluates a whole data class or the patient."
* extension[elementIndex].value[x] 1..1
* extension[elementIndex].value[x] only positiveInt
* extension[sam] ^short = "Mnemonic of the SAM assigned by the criterion"
* extension[sam].value[x] 1..1
* extension[sam].value[x] only string
* extension[failedPrerequisiteSam] ^short = "Mnemonic of the prerequisite SAM that failed, if any"
* extension[failedPrerequisiteSam] ^definition = "Present when the assigned SAM failed because one of its prerequisite SAMs failed. The issue is then classified with the HDQT dimension of the prerequisite SAM, not that of the assigned SAM."
* extension[failedPrerequisiteSam].value[x] 1..1
* extension[failedPrerequisiteSam].value[x] only string
* extension[scoringEffect] ^short = "Scoring | Informational | Plausibility | Detection"
* extension[scoringEffect].value[x] 1..1
* extension[scoringEffect].value[x] only code
* extension[scoringEffect].valueCode obeys piqi-scoring-effect-code
* extension[critical] ^short = "Whether the rubric flags this criterion as critical"
* extension[critical].value[x] 1..1
* extension[critical].value[x] only boolean

Profile: PIQIOperationOutcome
Parent: OperationOutcome
Id: piqi-operation-outcome
Title: "PIQI OperationOutcome"
Description: "An R4 OperationOutcome listing the findings from a completed evaluation of one message against a PIQI rubric, with one issue for each failed criterion evaluation. Passed and skipped evaluations are not reported. It complements the PIQI MeasureReport, which carries the scores, and is not used when the evaluation itself could not be completed."
* ^status = #draft
* obeys piqi-outcome-clean
* extension contains
    PIQIMessageId named messageId 0..1 and
    PIQIRubricName named rubricName 0..1
* issue obeys piqi-finding-dimension and piqi-finding-not-fatal and piqi-finding-severity
* issue ^short = "One failed criterion evaluation, or a statement that there were none"
* issue.extension contains PIQIFinding named finding 0..1
* issue.code ^comment = "Use the most specific applicable code, such as required for an unpopulated attribute or value for an invalid one. The HDQT dimension in details carries the precise classification."
* issue.details 1..1
* issue.details.coding ^slicing.discriminator.type = #value
* issue.details.coding ^slicing.discriminator.path = "system"
* issue.details.coding ^slicing.rules = #open
* issue.details.coding contains hdqt 0..1
* issue.details.coding[hdqt] ^short = "HDQT dimension of the SAM that failed"
* issue.details.coding[hdqt] from PIQIHDQTVS (required)
* issue.details.coding[hdqt].system 1..1
* issue.details.coding[hdqt].system = $PIQIHDQT
* issue.details.coding[hdqt].code 1..1
* issue.details.text 1..1
* issue.details.text ^short = "Description of the failure, without values from the message"
* issue.diagnostics ^comment = "Avoid including values from the evaluated message, because an OperationOutcome is often logged."
* issue.expression ^short = "FHIRPath to the element, only when the evaluated message is FHIR"
* issue.expression ^comment = "PIQI model paths such as labResults.referenceRange are not FHIRPath into the evaluated message. Identify the model entity in the finding extension instead."

RuleSet: PIQIExampleFinding(index, sequence, entity, sam, issuecode, dimension, text)
* issue[{index}].severity = #warning
* issue[{index}].code = #{issuecode}
* issue[{index}].details.coding[hdqt] = $PIQIHDQT#{dimension}
* issue[{index}].details.text = "{text}"
* issue[{index}].extension[finding].extension[criterionSequence].valuePositiveInt = {sequence}
* issue[{index}].extension[finding].extension[entity].valueString = "{entity}"
* issue[{index}].extension[finding].extension[elementIndex].valuePositiveInt = 1
* issue[{index}].extension[finding].extension[sam].valueString = "{sam}"
* issue[{index}].extension[finding].extension[scoringEffect].valueCode = #Scoring
* issue[{index}].extension[finding].extension[critical].valueBoolean = false

Instance: piqi-operation-outcome-example
InstanceOf: PIQIOperationOutcome
Title: "Example PIQI Laboratory OperationOutcome with Failures"
Description: "The three failed criteria (c4, c5 and c6) behind the 70% score in the partial MeasureReport example. The reference range and performed date are both unpopulated, so c5 and c6 fail on a prerequisite SAM."
Usage: #example
* extension[messageId].valueString = "example-lab-message-with-failures"
* extension[rubricName].valueString = "Simple Lab Observation Rubric"
* insert PIQIExampleFinding(0, 4, LAB_REFRNG, Attr_IsPopulated, required, Availability.Unpopulated, Reference range is not present)
* insert PIQIExampleFinding(1, 5, LAB_REFRNG, RangeValue_IsValid, required, Availability.Unpopulated, Reference range is not valid because it is not populated)
* issue[1].extension[finding].extension[failedPrerequisiteSam].valueString = "Attr_IsPopulated"
* insert PIQIExampleFinding(2, 6, LAB_PERFDT, Attr_IsDate, required, Availability.Unpopulated, Performed date is not a valid date because it is not populated)
* issue[2].extension[finding].extension[failedPrerequisiteSam].valueString = "Attr_IsPopulated"

Instance: piqi-operation-outcome-invalid-value-example
InstanceOf: PIQIOperationOutcome
Title: "Example PIQI OperationOutcome with an Invalid Value"
Description: "A reference range that is populated but invalid, in a message submitted as a FHIR Bundle. Because the source is FHIR, expression locates the element."
Usage: #example
* extension[messageId].valueString = "example-fhir-lab-message"
* extension[rubricName].valueString = "Simple Lab Observation Rubric"
* insert PIQIExampleFinding(0, 5, LAB_REFRNG, RangeValue_IsValid, value, Accuracy.InvalidValue, Reference range low value is greater than its high value)
* issue[0].expression = "Bundle.entry[1].resource.referenceRange[0]"

Instance: piqi-operation-outcome-clean-example
InstanceOf: PIQIOperationOutcome
Title: "Example PIQI OperationOutcome without Findings"
Description: "An evaluation in which no criterion failed. OperationOutcome requires at least one issue, so a single information issue states the result."
Usage: #example
* extension[messageId].valueString = "example-lab-message"
* extension[rubricName].valueString = "Simple Lab Observation Rubric"
* issue[0].severity = #information
* issue[0].code = #informational
* issue[0].details.text = "No findings: all applicable criteria passed"
