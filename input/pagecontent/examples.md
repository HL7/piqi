<blockquote class="note-to-balloters">
  <p> 
    This is a new page developed for the 2.0-ballot of the PIQI Implementation Guide as a standard for trial use (STU). As a new section, this content may change and considered a working draft until community review and feedback have been integrated.  
  </p>
</blockquote>

### Laboratory examples

These illustrative, non-FHIR JSON artifacts are adapted from the Learn PIQI [model](https://github.com/jddamore/learnpiqi/blob/main/src/piqi/model.js) and [rubric](https://github.com/jddamore/learnpiqi/blob/main/src/piqi/rubric.js):

- [PIQI model definition: laboratory subset](piqi-model-lab-example.json), conforming to the [PIQI Model Definition](StructureDefinition-PIQIModelDefinition.html) format.
- [PIQI evaluation rubric: laboratory observations](piqi-rubric-lab-example.json), conforming to the [PIQI Evaluation Rubric](StructureDefinition-PIQIRubric.html) format and referencing that model.

The model retains the source application's mapping paths as arrays, since the model definition format permits multiple paths for each data class or attribute. The rubric preserves the source's ten criteria, weights, SAM names, and parameter values; its criterion descriptions retain the original c1-c10 identifiers. Metadata absent from the source, including tenant, authority, version, failure labels, and non-critical flags, is illustrative. A null `conditionalSam` means that no condition is specified by the source rubric.

The example preserves Learn PIQI SAM names and represents the application's `system` and `codes` parameters with example `SYSTEM` and `CODES` mnemonics. These are application-specific conventions, not assertions that equivalent SAMs or parameters are available in a standard catalog. Implementers must align them with their own SAM definitions and parameter names before executing the rubric.

The related [FHIR MeasureReport examples](fhir_artifacts.html#laboratory-report-example) illustrate scores from this laboratory scenario. Their corresponding OperationOutcome examples show [three failed criteria](OperationOutcome-piqi-operation-outcome-example.html) and [no findings](OperationOutcome-piqi-operation-outcome-clean-example.html).
