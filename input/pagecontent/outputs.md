### PIQI Outputs

The results of PIQI scoring include both scoring data and a detailed log ("Evaluation Audit") of data quality issues. This guide includes a PIQI logical model of these outputs (in JSON) and also comparable FHIR R4 versions of these outputs using `MeasureReport` and `OperationOutcome`. See the [operation conformance](./conformance-operation.html) portion of this guide for expectations of when these various outputs are available. Examples of these are included in the [PIQI examples page](./examples.html)  

#### PIQI Output Logical Models  

##### PIQI Score Schema Logical Model

The [PIQI Score Result](StructureDefinition-PIQIScoreResult.html) logical model describes the JSON output from scoring one message. It covers the result envelope, scoring metadata, message-level and per-data-class summaries, and informational evaluation details. See the [PIQI score result JSON Schema](piqi-score-schema.json) for the original schema and its constraints.

##### PIQI Evaluation Audit Schema Logical Model

The [PIQI Audit](StructureDefinition-PIQIAudit.html) logical model describes the audit response envelope. Its `scoringData` reuses the scoring structure from [PIQI Score Result](StructureDefinition-PIQIScoreResult.html). The `auditedMessage` value is serialized JSON text; [PIQI Audited Message](StructureDefinition-PIQIAuditedMessage.html) describes its parsed content. Supporting logical models describe audit assessment items, captured codeable-concept data, attribute fields, and element score summaries.

#### FHIR Output Profiles

##### FHIR MeasureReport

The proposed [PIQI MeasureReport](StructureDefinition-piqi-measure-report.html) is a FHIR R4 representation of the results of evaluating one message. The PIQI model, rubric, and SAMs remain non-FHIR artifacts. See the [example report](MeasureReport-piqi-measure-report-example.html) and the [score result schema](piqi-score-schema.json).

FHIR R4 requires a `MeasureReport.measure` canonical and a reporting `period`, neither of which is supplied by the PIQI score schema. The sender must provide a FHIR Measure and reporting period appropriate to its use case. The Measure must define the interpretation of the message and data-class groups and of the numerator and denominator as counts of applicable criterion evaluations, not counts of patients. Its canonical is **not** the name or a fabricated URL of the non-FHIR PIQI rubric; the rubric name is carried separately. The example uses an illustrative Measure URL, not a published Measure.

| PIQI score result | MeasureReport representation |
|---|---|
| `succeeded` | `status`: `complete` for true, `error` for false |
| `elapsedTimeInMS` | `elapsedTime` extension, in milliseconds |
| `processDate` | `date` |
| `channelMnemonic`, `dataProviderID`, `dataSourceID`, `evaluationRubric`, `messageID` | Corresponding report extensions |
| `messageResults` | One group coded `message` |
| `dataClassResults` | Groups coded `data-class`, with data class name and instance count extensions |
| `numerator`, `denominator` | Group populations coded `numerator` and `denominator`; counts are criterion evaluations |
| `piqiScore` | Group `measureScore` as a whole-number percentage with UCUM code `%` |
| `criticalFailureCount`, `weightedNumerator`, `weightedDenominator`, `weightedPIQIScore` | Corresponding group extensions |
| `informationalResults` | Repeating informational result extensions, each grouping criterion details by data class |
| `detectionResults`, `plausibilityResults` | Repeating extensions; each value is one JSON object serialized as a string, pending defined item structures |

###### Results by data class

A complete report contains one overall message group. It may also contain zero or more separate `data-class` groups, each reporting results for a named data class within that same message. These are separate MeasureReport groups, not a prescribed `group.stratifier`. The overall group covers applicable evaluations across the message; each data-class group covers those within its named class.

Each data-class group includes the class name, its instance count, the unweighted percentage, passing and applicable evaluation counts, weighted numerator and denominator, weighted percentage, and critical failure count. Omitting a data-class group means its result was not reported, not that its score or instance count is zero. The referenced Measure must define the groups and their interpretation.

Empty result arrays are represented by absence of the corresponding repeating element. An informational group with an empty `evaluationList` retains its data class name. A report with `status = error` contains no score groups: FHIR states that score data is not available until the report is complete. The score schema requires `scoringData` even when `succeeded` is false, despite describing it as present on success; error reports therefore cannot preserve score groups supplied in such an input. An implementation needing lossless exchange of that case must retain the original score result separately.

Counts and elapsed milliseconds use FHIR `unsignedInt`, whose range is smaller than the schema's unrestricted nonnegative integers. The profile does not define the score for a zero denominator, recalculate scores, or assume a rounding rule beyond the schema's whole-number percentages. Detection and plausibility JSON strings must contain objects; their contents are opaque and are not validated by this profile. FHIR strings cannot represent empty strings, so empty schema strings likewise require separate handling.

##### FHIR OperationOutcome

The [PIQI OperationOutcome](StructureDefinition-piqi-operation-outcome.html) is a FHIR R4 representation of findings from a completed evaluation of one message against a PIQI rubric. It complements the MeasureReport: the report carries scores, while the OperationOutcome explains individual failures. It is not used when the evaluation itself could not be completed.

Each failed criterion evaluation is represented by an `issue` with an HDQT dimension and a description. The finding extension identifies the evaluated model entity and assigned SAM, its scoring effect and criticality, and may also identify the rubric criterion sequence, element position, and failed prerequisite SAM. An issue may include a FHIRPath expression when the evaluated message is FHIR; PIQI model paths are not FHIRPath expressions into that message. Issue descriptions should avoid including message values.

When there are no findings, the outcome uses a single informational issue to state that result. Passed and skipped evaluations are not individually recorded, so this profile is not a complete audit trail. A MeasureReport may optionally reference the outcome for the same evaluation as described above.

Examples show [three laboratory failures](OperationOutcome-piqi-operation-outcome-example.html), an [invalid value in a FHIR message](OperationOutcome-piqi-operation-outcome-invalid-value-example.html), and an illustrative [evaluation without findings](OperationOutcome-piqi-operation-outcome-clean-example.html). The no-findings example is linked from the laboratory MeasureReport with ten passing criteria.

###### Findings

The optional `findings` extension references a [PIQI OperationOutcome](StructureDefinition-piqi-operation-outcome.html) for the same completed evaluation. The report and outcome can both carry the evaluated message ID and rubric name; these should agree when present, although they do not by themselves uniquely identify a particular evaluation run. Absence of the reference does not mean there were no findings.

The OperationOutcome describes failed criterion evaluations, or states that there were no findings. It does not record passed or skipped evaluations and is therefore not a complete evaluation audit trail. Its issues may classify a failure by a failed prerequisite SAM's HDQT dimension, while a report's dimension stratifier may group scores by the assigned SAM's dimension; their counts need not match.