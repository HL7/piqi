### PIQI MeasureReport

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

#### Results by data class

A complete report contains one overall message group. It may also contain zero or more separate `data-class` groups, each reporting results for a named data class within that same message. These are separate MeasureReport groups, not a prescribed `group.stratifier`. The overall group covers applicable evaluations across the message; each data-class group covers those within its named class.

Each data-class group includes the class name, its instance count, the unweighted percentage, passing and applicable evaluation counts, weighted numerator and denominator, weighted percentage, and critical failure count. Omitting a data-class group means its result was not reported, not that its score or instance count is zero. The referenced Measure must define the groups and their interpretation.

Empty result arrays are represented by absence of the corresponding repeating element. An informational group with an empty `evaluationList` retains its data class name. A report with `status = error` contains no score groups: FHIR states that score data is not available until the report is complete. The score schema requires `scoringData` even when `succeeded` is false, despite describing it as present on success; error reports therefore cannot preserve score groups supplied in such an input. An implementation needing lossless exchange of that case must retain the original score result separately.

Counts and elapsed milliseconds use FHIR `unsignedInt`, whose range is smaller than the schema's unrestricted nonnegative integers. The profile does not define the score for a zero denominator, recalculate scores, or assume a rounding rule beyond the schema's whole-number percentages. Detection and plausibility JSON strings must contain objects; their contents are opaque and are not validated by this profile. FHIR strings cannot represent empty strings, so empty schema strings likewise require separate handling.

### PIQI OperationOutcome

The [PIQI OperationOutcome](StructureDefinition-piqi-operation-outcome.html) is a FHIR R4 representation of findings from a completed evaluation of one message against a PIQI rubric. It complements the MeasureReport: the report carries scores, while the OperationOutcome explains individual failures. It is not used when the evaluation itself could not be completed.

Each failed criterion evaluation is represented by an `issue` with an HDQT dimension and a description. The finding extension identifies the evaluated model entity and assigned SAM, its scoring effect and criticality, and may also identify the rubric criterion sequence, element position, and failed prerequisite SAM. An issue may include a FHIRPath expression when the evaluated message is FHIR; PIQI model paths are not FHIRPath expressions into that message. Issue descriptions should avoid including message values.

When there are no findings, the outcome uses a single informational issue to state that result. Passed and skipped evaluations are not individually recorded, so this profile is not a complete audit trail. A MeasureReport may optionally reference the outcome for the same evaluation as described above.

Examples show [three laboratory failures](OperationOutcome-piqi-operation-outcome-example.html), an [invalid value in a FHIR message](OperationOutcome-piqi-operation-outcome-invalid-value-example.html), and an illustrative [evaluation without findings](OperationOutcome-piqi-operation-outcome-clean-example.html). The no-findings example is linked from the laboratory MeasureReport with ten passing criteria.

#### Findings

The optional `findings` extension references a [PIQI OperationOutcome](StructureDefinition-piqi-operation-outcome.html) for the same completed evaluation. The report and outcome can both carry the evaluated message ID and rubric name; these should agree when present, although they do not by themselves uniquely identify a particular evaluation run. Absence of the reference does not mean there were no findings.

The OperationOutcome describes failed criterion evaluations, or states that there were no findings. It does not record passed or skipped evaluations and is therefore not a complete evaluation audit trail. Its issues may classify a failure by a failed prerequisite SAM's HDQT dimension, while a report's dimension stratifier may group scores by the assigned SAM's dimension; their counts need not match.

#### Laboratory report example

The [laboratory report example](MeasureReport-piqi-measure-report-example.html) adapts a report with ten passing criteria and four HDQT dimension strata. Relative to the submitted report:

- The overall group is coded `message`; the population codes identify the numerator and denominator. The example interprets 10 earned points out of 10 possible as 10 passing criterion evaluations out of 10 applicable evaluations.
- The original score of `1` is interpreted as a fraction and represented as `100` percent, using UCUM `%`. The same scale is used in the strata. Their numerator and denominator counts are represented as populations instead of embedding counts in `Quantity.unit`.
- The criterion IDs and descriptions are retained together in each stratum's `value.text`. R4 does not define `stratum.displayName`. The HDQT labels remain text, not asserted terminology codes. The profile permits these stratifiers but does not define their codes or require them.
- The original rubric URN identifies a non-FHIR rubric, not a FHIR Measure. The example uses a placeholder Measure canonical and carries the rubric name in the `rubricName` extension. The placeholder Measure is not supplied or validated here; a real report must reference a FHIR Measure that defines its groups, populations, and stratifiers.

The input did not supply elapsed time, channel, provider, source, message ID, critical failure count, or weighted totals. The example uses illustrative metadata and assumes each criterion was evaluated once, all ten passed, and all weights were one, giving zero critical failures and a weighted score of 100%. These values are not facts inferred from the submitted report. No data-class results are invented.

The [second laboratory report](MeasureReport-piqi-measure-report-partial-example.html) shows seven of ten criteria passing; c4, c5, and c6 fail. Its overall score is 70%. The four HDQT strata retain their reported counts and scores, including 33.33% for the supplied approximate score of 0.3333 and count of 1 out of 3.

The report links to an [example OperationOutcome](OperationOutcome-piqi-operation-outcome-example.html) describing those three failures. The missing reference range and performed date, and the prerequisite failures, are illustrative details not supplied in the original report.

The [example rubric](https://github.com/jddamore/learnpiqi/blob/main/src/piqi/rubric.js) assigns each criterion a weight of one, so the example reports weighted totals of 7 and 10 and a weighted score of 70%, assuming each criterion was evaluated once. Its [model](https://github.com/jddamore/learnpiqi/blob/main/src/piqi/model.js) identifies the Lab Results data class; the report does not supply an instance count, so no data-class group is added. Run metadata is illustrative. The rubric does not specify criticality, so the required critical failure count of zero is also an example assumption, not a conclusion about the failed criteria. The same placeholder Measure limitation applies.
