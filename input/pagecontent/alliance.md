<style>
td, th {
   border: 1px solid black!important;
   max-width:500px;
}
</style>

### PIQI Alliance and the HL7 PIQI Framework

This page describes how the PIQI Alliance relates to this guide. It covers which material is published by HL7, which material is maintained by the Alliance, and how implementers should treat each.

#### Summary

| | HL7 PIQI Framework (this guide) | PIQI Alliance |
|---|---|---|
| **What it is** | The specification that defines the PIQI Framework | Specific content (PIQI Models/Rubrics) built on that specification |
| **Examples** | The structure of a PIQI Model, taxonomy of issues, the role of Simple Assessment Modules (SAMs), the structure of an Evaluation Rubric, and the scoring method | Specific PIQI Models, Evaluation Rubrics, consensus PIQI instances and testing artifacts |
| **Governed by** | HL7 International, through HL7 processes including balloting and publication | The PIQI Alliance, under the PIQI Alliance Governance Framework |
| **Maturity labels** | HL7 ballot statuses and HL7 maturity levels. This guide is a standard for trial use (STU) | PIQI Alliance maturity levels (e.g. Community Draft, Alliance Draft, Alliance Approved) |
| **Where it is published** | HL7 website | The PIQI Alliance GitHub repository |
| **Required for conformance?** | Yes, it is the specification | No, these are consensus instances for common use cases |

#### The HL7 PIQI Framework

This guide defines the PIQI Framework itself. HL7 International publishes and maintains it through its normal processes, including balloting. The framework defines:

- the structure of a [PIQI Model](StructureDefinition-PIQIModelDefinition.html), a patient-oriented, flat information model made up of data classes;
- the structure of an [PIQI Evaluation Rubric](StructureDefinition-PIQIRubric.html), a use-case-specific collection of configured SAMs aligned to a PIQI Model
- the structure and roles of [Simple Assessment Modules (SAMs)](StructureDefinition-PIQISAM.html), logical tests that return pass, fail or skip;
- the [output artifacts](outputs.html) of scoring and evaluation  

#### The PIQI Alliance

The PIQI Alliance is a community of organizations that develops, reviews, tests and publishes content built on the PIQI Framework. The Alliance is the governance authority for that content. It works under its own governance framework, separate from HL7, which sets out how content is submitted, reviewed, tested, approved, versioned and deprecated.

PIQI is an open framework. Anyone may develop PIQI content, with or without the Alliance. The Alliance offers a shared process for content when authors want PIQI content reviewed, tested and adopted more widely.

#### Principles Governing the Relationship

**Conformance:** Every item of Alliance content must state which version of the HL7 PIQI specification it conforms to. Where Alliance content and this guide conflict, this guide controls for the definitions it contains.

**Independence:** Implementers may conform to this guide without using any Alliance content. Alliance content is one way to apply the specification, not a requirement of it.

**Framework:** Changes to the PIQI Framework itself, as opposed to content built on it, go through HL7's processes. The Alliance may coordinate and submit such proposals to HL7, but it does not change the specification.

**Separate Hosting:** Alliance content is hosted in the PIQI Alliance GitHub repository, not on HL7 sites or in HL7 build processes. This keeps the boundary between HL7-published material and Alliance-governed material clear.

**Separate Maturity:** PIQI Alliance maturity levels are not HL7 ballot statuses or HL7 maturity levels, and the two should not be compared or combined.

#### Non-regulatory Status

PIQI Alliance decisions and maturity levels are not standards, government policy or regulation, certification criteria, procurement requirements, mandatory interoperability obligations, endorsements or compliance determinations. Alliance approval of content is not an HL7 endorsement and not a government endorsement.

#### Guidance for Implementers

- To conform to the PIQI Framework, follow this guide.
- To reuse existing PIQI Models, Evaluation Rubrics, see the PIQI Alliance GitHub repository.  Check each item's maturity level and the HL7 PIQI specification version it targets. The PIQI Alliance includes a full clinical model/rubric and claims model/rubric aligned with this guide. 
- To contribute content for broader use, follow the PIQI Alliance Governance Framework, published in the Alliance repository.
- To propose a change to the framework itself, use HL7's processes for this guide, such as submitting a change request through HL7 Jira.

#### Links

- PIQI Alliance GitHub repository: [link to be added]
- PIQI Alliance Governance Framework: [link to be added]
- [PIQI Alliance website](https://piqiframework.org/alliance/)
