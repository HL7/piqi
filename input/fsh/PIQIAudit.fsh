// The PIQI Audit format: a score result envelope with a serialized, field-level audit.

CodeSystem: PIQIAssessmentStatus
Id: piqi-assessment-status
Title: "PIQI Assessment Status"
Description: "Possible outcomes of a criterion assessment in a PIQI audit."
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #Passed "Passed" "The criterion assessment passed."
* #Failed "Failed" "The criterion assessment failed."
* #Skipped "Skipped" "The criterion assessment was skipped."

ValueSet: PIQIAssessmentStatusVS
Id: piqi-assessment-status
Title: "PIQI Assessment Status Value Set"
Description: "Possible outcomes of a criterion assessment in a PIQI audit."
* ^status = #active
* ^experimental = false
* include codes from system PIQIAssessmentStatus

Invariant: piqi-audit-numeric-string
Description: "The value is an integer encoded as a string"
Severity: #error
Expression: "matches('^-?[0-9]+$')"

RuleSet: PIQIAuditNumericString(path)
* {path} obeys piqi-audit-numeric-string

Logical: PIQIAudit
Id: PIQIAudit
Title: "PIQI Audit"
Description: "The JSON format for a PIQI audit response: a score result envelope plus a serialized JSON document containing field-level audit detail for the source message."
* ^status = #active
* auditedMessage 1..1 string "Audited message" "Full field-level audit of the source message, serialized as a JSON string. Its parsed content is described by PIQIAuditedMessage."
* elapsedTimeInMS 1..1 integer "Audit elapsed time" "Time taken to score and audit the message, in milliseconds."
* elapsedTimeInMS obeys piqi-nonnegative
* scoringData 1..1 contentReference http://hl7.org/xprod/ig/uv/piqi/StructureDefinition/PIQIScoreResult#PIQIScoreResult.scoringData "Scoring data" "Rolled-up PIQI score result, in the same shape as scoringData in PIQI Score Result."
* succeeded 1..1 boolean "Audit succeeded" "Whether the audit run completed successfully."

Logical: PIQIAuditedMessage
Id: PIQIAuditedMessage
Title: "PIQI Audited Message"
Description: "The parsed JSON content serialized in the auditedMessage property of PIQIAudit. The patient object uses dynamic keys for data class field names."
* ^status = #active
* EntityModelMnemonic 1..1 string "Entity model mnemonic" "Mnemonic of the PIQI model to which the source message was mapped for auditing."
* EntityModelMnemonic obeys piqi-mnemonic
* DataProviderID 1..1 string "Data provider identifier" "Identifier of the organization or system that provided the data."
* DataSourceID 1..1 string "Data source identifier" "Identifier of the specific data source or feed from which the message came."
* MessageID 1..1 string "Message identifier" "Identifier of the audited message, typically derived from the source filename."
* Audit 1..1 BackboneElement "Message audit summary" "PIQI score summary rolled up across the audited message."
* Audit.messageNumerator 1..1 string "Message numerator" "Number of applicable criteria that passed across the message."
* insert PIQIAuditNumericString(Audit.messageNumerator)
* Audit.messageDenominator 1..1 string "Message denominator" "Number of applicable criteria evaluated across the message."
* insert PIQIAuditNumericString(Audit.messageDenominator)
* Audit.messageScore 1..1 string "Message score" "Unweighted PIQI score from 0 to 100 for the message, encoded as a string."
* insert PIQIAuditNumericString(Audit.messageScore)
* Audit.messageNumeratorWeighted 1..1 string "Weighted message numerator" "Weighted numerator across the message, encoded as a string."
* insert PIQIAuditNumericString(Audit.messageNumeratorWeighted)
* Audit.messageDenominatorWeighted 1..1 string "Weighted message denominator" "Weighted denominator across the message, encoded as a string."
* insert PIQIAuditNumericString(Audit.messageDenominatorWeighted)
* Audit.messageScoreWeighted 1..1 string "Weighted message score" "Weighted PIQI score from 0 to 100 for the message, encoded as a string."
* insert PIQIAuditNumericString(Audit.messageScoreWeighted)
* Audit.messageCriticalFailureCount 1..1 string "Message critical failure count" "Number of failed criteria flagged critical across the message, encoded as a string."
* insert PIQIAuditNumericString(Audit.messageCriticalFailureCount)
* patient 1..1 BackboneElement "Audited patient data" "Object keyed by the model's data class field names. Each key has an array of data class instances; arbitrary property names and their associated arrays are described by the JSON Schema patternProperties and additionalProperties rules."

Logical: PIQIAuditCodeableConceptData
Id: PIQIAuditCodeableConceptData
Title: "PIQI Audit Codeable Concept Data"
Description: "Captured value of a Codeable Concept attribute: optional codings and required display text."
* ^status = #active
* codings 0..* BackboneElement "Codings" "Coded representations of the value, if any were present. This array is optional and may be empty."
* insert JsonEmptyArrayEither(codings)
* codings.system 1..1 string "Code system" "URI of the code system."
* codings.code 1..1 string "Code" "Code value."
* codings.display 1..1 string "Display" "Human-readable display text for the code."
* text 1..1 string "Text" "Display text for the value."

Logical: PIQIAuditAssessmentItem
Id: PIQIAuditAssessmentItem
Title: "PIQI Audit Assessment Item"
Description: "Outcome of applying one rubric criterion to an attribute instance."
* ^status = #active
* attributeMnemonic 1..1 string "Attribute mnemonic" "Mnemonic of the model attribute evaluated."
* attributeMnemonic obeys piqi-mnemonic
* attributeName 1..1 string "Attribute name" "Human-readable name of the model attribute evaluated."
* assessment 1..1 string "Assessment" "Human-readable label of the criterion applied."
* effect 1..1 code "Assessment effect" "Whether this assessment counted toward the score or was informational only."
* effect from PIQIScoringEffectVS (required)
* status 1..1 code "Assessment status" "Outcome of the assessment."
* status from PIQIAssessmentStatusVS (required)
* reason 1..1 string "Assessment reason" "Explanation of the outcome, particularly for failures; empty when not applicable."

Logical: PIQIAuditAttributeField
Id: PIQIAuditAttributeField
Title: "PIQI Audit Attribute Field"
Description: "An attribute in an audited data class instance, with its captured value and optional audit detail."
* ^status = #active
* data[x] 0..1 string or PIQIAuditCodeableConceptData "Captured data" "Captured value of the attribute: a string or a structured codeable-concept object."
* attributeAudit 0..1 BackboneElement "Attribute audit" "Audit detail when the attribute was in scope for scoring."
* attributeAudit.scoringData 1..1 BackboneElement "Attribute scoring data" "Rolled-up score summary for this attribute instance."
* attributeAudit.scoringData.attributeScore 1..1 string "Attribute score" "Unweighted PIQI score from 0 to 100 for this attribute instance, encoded as a string."
* insert PIQIAuditNumericString(attributeAudit.scoringData.attributeScore)
* attributeAudit.scoringData.attributeScoreWeighted 1..1 string "Weighted attribute score" "Weighted PIQI score from 0 to 100 for this attribute instance, encoded as a string."
* insert PIQIAuditNumericString(attributeAudit.scoringData.attributeScoreWeighted)
* attributeAudit.scoringData.attributeCriticalFailureCount 1..1 string "Attribute critical failure count" "Number of critical failed criteria for this attribute instance, encoded as a string."
* insert PIQIAuditNumericString(attributeAudit.scoringData.attributeCriticalFailureCount)
* attributeAudit.scoringData.attributeNumerator 1..1 string "Attribute numerator" "Number of applicable criteria that passed for this attribute instance, encoded as a string."
* insert PIQIAuditNumericString(attributeAudit.scoringData.attributeNumerator)
* attributeAudit.scoringData.attributeDenominator 1..1 string "Attribute denominator" "Number of applicable criteria evaluated for this attribute instance, encoded as a string."
* insert PIQIAuditNumericString(attributeAudit.scoringData.attributeDenominator)
* attributeAudit.assessmentItems 0..* PIQIAuditAssessmentItem "Scoring assessments" "Assessments that counted toward the PIQI score. This array is required and may be empty."
* insert JsonEmptyArrayPresent(attributeAudit.assessmentItems)
* attributeAudit.InformationalItems 0..* PIQIAuditAssessmentItem "Informational assessments" "Assessments that did not count toward the PIQI score. This array is required and may be empty."
* insert JsonEmptyArrayPresent(attributeAudit.InformationalItems)

Logical: PIQIAuditElementSummary
Id: PIQIAuditElementSummary
Title: "PIQI Audit Element Summary"
Description: "PIQI score summary rolled up across all attributes of one data class instance."
* ^status = #active
* elementScore 1..1 string "Element score" "Unweighted PIQI score from 0 to 100 for this data class instance, encoded as a string."
* insert PIQIAuditNumericString(elementScore)
* elementScoreWeighted 1..1 string "Weighted element score" "Weighted PIQI score from 0 to 100 for this data class instance, encoded as a string."
* insert PIQIAuditNumericString(elementScoreWeighted)
* elementCriticalFailureCount 1..1 string "Element critical failure count" "Number of critical failed criteria within this data class instance, encoded as a string."
* insert PIQIAuditNumericString(elementCriticalFailureCount)
* elementNumerator 1..1 string "Element numerator" "Number of applicable criteria that passed within this data class instance, encoded as a string."
* insert PIQIAuditNumericString(elementNumerator)
* elementDenominator 1..1 string "Element denominator" "Number of applicable criteria evaluated within this data class instance, encoded as a string."
* insert PIQIAuditNumericString(elementDenominator)

Logical: PIQIAuditDataClassInstance
Id: PIQIAuditDataClassInstance
Title: "PIQI Audit Data Class Instance"
Description: "One instance of a data class in the source message. In addition to elementAudit, each model attribute is represented by a dynamically named property conforming to PIQIAuditAttributeField."
* ^status = #active
* elementAudit 0..1 PIQIAuditElementSummary "Element audit" "Score summary rolled up across all attributes of this instance."

