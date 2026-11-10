Alias: $LNC = http://loinc.org
Alias: $SCT = http://snomed.info/sct
Alias: $UCUM = http://unitsofmeasure.org

Instance: AssemblyInstructions-BirthTo5
InstanceOf: Questionnaire
Usage: #example
Title: "Aboriginal and Torres Strait Islander Health Check (Infants and Preschool)"
Description: "Aboriginal and Torres Strait Islander Health Check (Infants and Preschool) assessment form."

* contained[+] = YesNo
* contained[+] = YesNoNA
* contained[+] = clinical-condition-1
* contained[+] = administrative-gender
* contained[+] = AboriginalTorresStraitIslander
* contained[+] = PrimaryCarerParentGrandparent
* contained[+] = australian-pronouns-1
* contained[+] = australian-states-territories-2
* contained[+] = gender-identity-response-1
* contained[+] = biological-sex-1

//assemble expectation
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assemble-expectation"
  * valueCode = #assemble-root

//launch context
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
  * extension[+]
    * url = "name"
    * valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
  * extension[+]
    * url = "type"
    * valueCode = #Patient
  * extension[+]
    * url = "description"
    * valueString = "The patient that is to be used to pre-populate the form"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
  * extension[+]
    * url = "name"
    * valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#user
  * extension[+]
    * url = "type"
    * valueCode = #Practitioner
  * extension[+]
    * url = "description"
    * valueString = "The practitioner user that is to be used to pre-populate the form"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
  * extension[+]
    * url = "name"
    * valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#encounter
  * extension[+]
    * url = "type"
    * valueCode = #Encounter
  * extension[+]
    * url = "description"
    * valueString = "The encounter that is to be used to pre-populate the form"


//Age - variable to store age value from questionnaire response for use in throughout including CVD risk
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "age"
    * language = #text/fhirpath
    * expression = "repeat(item).where(linkId='e2a16e4d-2765-4b61-b286-82cfc6356b30').answer.value"


//Condition variables
  //fhir query variable for all Conditions with category = problem-list-item. Used in medical history and CVD risk
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "Condition"
    * language = #application/x-fhir-query
    * expression = "Condition?patient={{%patient.id}}&category=http://terminology.hl7.org/CodeSystem/condition-category|problem-list-item"

// Sex at birth variables
  //fhir query variable for patient extension individual-recordedSexOrGender for use in patient details
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "SexAtBirthCoding"
    * language = #text/fhirpath
    * expression = "%patient.extension.where(exists(url='http://hl7.org/fhir/StructureDefinition/individual-recordedSexOrGender' and extension.where(exists(url='type' and value.coding.code='1515311000168102')) and extension.where(url='effectivePeriod').value.end.empty())).extension.where(url='value').value.coding"

//Blood pressure variables
  //fhir query variable blood pressure observations sorted by date descending
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "ObsBloodPressure"
    * language = #application/x-fhir-query
    * expression = "Observation?code=85354-9&_sort=-date&patient={{%patient.id}}" 
  //client side filtering on Observations to get latest resource with final/amended/corrected status
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "ObsBloodPressureLatest"
    * language = #text/fhirpath
    * expression = "%ObsBloodPressure.entry.resource.where(status = 'final' or status = 'amended' or status = 'corrected').first()"

//Height variables
  //fhir query variable for height observations sorted by date descending
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "ObsBodyHeight"
    * language = #application/x-fhir-query
    * expression = "Observation?code=8302-2&_sort=-date&patient={{%patient.id}}"
  //client side filtering on Observations to get latest resource with final/amended/corrected status
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "ObsBodyHeightLatest"
    * language = #text/fhirpath
    * expression = "%ObsBodyHeight.entry.resource.where(status = 'final' or status = 'amended' or status = 'corrected').first()"

//Weight variables
  //fhir query variable for weight observations sorted by date descending
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "ObsBodyWeight"
    * language = #application/x-fhir-query
    * expression = "Observation?code=29463-7&_sort=-date&patient={{%patient.id}}"
  //client side filtering on Observations to get latest resource with final/amended/corrected status
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "ObsBodyWeightLatest"
    * language = #text/fhirpath
    * expression = "%ObsBodyWeight.entry.resource.where(status = 'final' or status = 'amended' or status = 'corrected').first()"

//R5 preadoption extensions
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/artifact-versionAlgorithm"
  * valueCoding
    * system = "http://hl7.org/fhir/version-algorithm"
    * code = #semver

//workaround to stop server stripping of value sets referenced as canonical
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#YesNoNA"
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#YesNo"
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#clinical-condition-1"
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#administrative-gender"
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#AboriginalTorresStraitIslander"
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#PrimaryCarerParentGrandparent"
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#australian-pronouns-1"
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#australian-states-territories-2"
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#gender-identity-response-1"
* extension[+]
  * url = "https://smartforms.csiro.au/ig/StructureDefinition/ContainedResourceReference"
  * valueReference.reference = "#biological-sex-1"

* meta.profile[+] = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-modular"
* url = "http://www.health.gov.au/assessments/mbs/715/BirthTo5"
* name = "AboriginalTorresStraitIslanderHealthCheckBirthTo5"
* title = "Aboriginal and Torres Strait Islander Health Check (Infants and Preschool)"
* status = #draft
* experimental = false
* subjectType[+] = #Patient
* date = "2026-10-06"
* jurisdiction.coding = urn:iso:std:iso:3166#AU

// Root 
* item[+] 
  * linkId = "fd5af92e-c248-497a-8007-ee0952ccd4d9"  
  * type = #group
  * extension[http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl][+].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#tab-container
  // Health priorities summary variables
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryCurrentPriorities"
    * language = #text/fhirpath
    * expression = "item.where(linkId='b3a3eee2-f340-452e-9d05-d1f54f677b81').item.where(linkId='7cd424e5-7672-4e99-8a99-30b1fb3043fd').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryMedicalHistory"
    * language = #text/fhirpath
    * expression = "item.where(linkId='28d5dbe4-1e65-487c-847a-847f544a6a91').item.where(linkId='62774152-8a6e-4449-af9f-87bdce8b9bf5').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryRegularMedications"
    * language = #text/fhirpath
    * expression = "item.where(linkId='7dfe7c6a-ca7f-4ddf-9241-a7b918a9695a').item.where(linkId='aa9ff2ed-bcd2-406d-a9ff-89c201df2605').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryAllergiesAdverseReactions"
    * language = #text/fhirpath
    * expression = "item.where(linkId='allergy').item.where(linkId='3e689aeb-69a1-4a9b-93bd-50377511dd9b').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryFamilyHistory"
    * language = #text/fhirpath
    * expression = "item.where(linkId='01f67f0b-e3be-48d8-a2ad-4c54f469cd13').item.where(linkId='49ee4583-c608-41d4-a1e9-c06cf4292369').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummarySocialHistory"
    * language = #text/fhirpath
    * expression = "item.where(linkId='a5cc8a8f-89cf-470c-a6bd-ce9da2f64ee9').item.where(linkId='76d51512-b94a-4092-b3ae-a656fbb9c360').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryLearningDevelopment"
    * language = #text/fhirpath
    * expression = "item.where(linkId='3e7d7246-98f8-4803-b063-8405ac30b086').item.where(linkId='5ab80929-5901-431d-bf68-67d532f5fa58').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryHealthyEating"
    * language = #text/fhirpath
    * expression = "item.where(linkId='ae7a3801-9491-4b1f-820c-678236d18f56').item.where(linkId='301789b0-8c6a-470d-8787-0ac6597e3bea').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryPhysicalActivityScreenTimeNotOlder"
    * language = #text/fhirpath
    * expression = "item.where(linkId='74736baa-455b-41d2-af98-fb65cd463e97').item.where(linkId='ccbd7fbf-0d40-4cb3-82b3-ad2c7cc7bba2').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryEyeHealth"
    * language = #text/fhirpath
    * expression = "item.where(linkId='961da481-1698-4a1d-962b-a9c2185e335a').item.where(linkId='8dcdc04c-7655-4b47-88eb-8425f0cdc0d0').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryEarHealthHearing"
    * language = #text/fhirpath
    * expression = "item.where(linkId='de71bbd0-178c-4974-9c75-55d5a48c66f7').item.where(linkId='ac87b23a-b022-4d62-9e82-1c56583bca34').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryOralDentalHealth"
    * language = #text/fhirpath
    * expression = "item.where(linkId='bde9ab00-a20f-4a7c-9266-11f53f60c65f').item.where(linkId='875574fa-9769-42ca-8381-9e80c3e5233d').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummarySkin"
    * language = #text/fhirpath
    * expression = "item.where(linkId='7d4772cb-a1cd-49d9-853f-883ccd8343a6').item.where(linkId='88d23fa4-df88-43ab-a1d0-69315d55c3bf').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryImmunisation"
    * language = #text/fhirpath
    * expression = "item.where(linkId='205677d6-17c7-4285-a7c4-61aa02b6c816').item.where(linkId='bcd1c9f2-889e-41e5-8c2b-a70221c5cec5').answer.value"
  * extension[http://hl7.org/fhir/StructureDefinition/variable][+].valueExpression
    * name = "HealthPrioritiesSummaryExamination"
    * language = #text/fhirpath
    * expression = "item.where(linkId='c587e3b6-b91a-40dc-9a16-179342d001e9').item.where(linkId='fcbfa6e1-c101-4675-969d-aa11027859c2').answer.value"
  // Subquestionnnaire inputs  
  // About The Health Check
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/AboutTheHealthCheck|0.4.0"
    * linkId = "cd3303a6-e3b6-4732-80e8-54d2bd740beb"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/AboutTheHealthCheck|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Consent
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/Consent|0.4.0"
    * linkId = "fab52f87-22a6-4a54-9797-0bb6b0f5d2a2"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/Consent|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Patient Details
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/PatientDetails|0.4.0"
    * linkId = "1d10910d-c195-4964-bdc6-98310a44719e"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/PatientDetails|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Current Priorities
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/CurrentPriorities|0.4.0"
    * linkId = "7692f28c-7c0a-48ea-b27d-a8489974377d"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/CurrentPriorities|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Medical History and Current Problems
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/MedicalHistoryCurrentProblems|0.4.0"
    * linkId = "15f83d80-f49a-4852-a20f-18db9b951e53"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/MedicalHistory|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Regular Medications
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/RegularMedications|0.4.0"
    * linkId = "3a7151ef-d63b-4818-8367-03d394383a61"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/RegularMedications|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Allergies Adverse Reactions
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/AllergiesAdverseReactions|0.4.0"
    * linkId = "334853dc-88d4-4cb1-a119-bb0ff6ea0516"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/AllergiesAdverseReactions|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Family History
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/FamilyHistory|0.4.0"
    * linkId = "1ab9b519-85ce-48ee-a408-8f0b9b74d112"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/FamilyHistory|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Social History Child
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/SocialHistoryChild|0.4.0"
    * linkId = "a43517f9-538e-4a4d-8789-b6c3d44206ba"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/SocialHistoryChild|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Learning And Development
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/LearningAndDevelopment|0.4.0"
    * linkId = "3f554c37-7d0e-4b14-8f7f-a9ec665cc0a6"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/LearningAndDevelopment|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Healthy Eating
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/HealthyEating|0.4.0"
    * linkId = "e0962739-c506-41d4-afd7-ab1b90db9cb4"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/HealthyEating|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Physical Activity And Screen Time
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/PhysicalActivityAndScreenTime|0.4.0"
    * linkId = "63cfb279-cd7d-41ed-a54b-0c17b6efe609"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/PhysicalActivityAndScreenTime|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Red Flags Early Identification Guide For Children
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/RedFlagsEarlyIdentificationGuide|0.4.0"
    * linkId = "db70690e-2199-495a-9919-53697efaf913"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/RedFlagsEarlyIdentificationGuide|0.4.0] not available. Unable to display all questions."
    * type = #display    
  // Eye Health
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/EyeHealth|0.4.0"
    * linkId = "56ad8128-0e12-4779-8ff4-47dcff6b29b5"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/EyeHealth|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Ear Health And Hearing
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/EarHealthAndHearing|0.4.0"
    * linkId = "a8161e91-7cff-403f-85e6-982a9bc8fca6"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/EarHealthAndHearing|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Oral And Dental Health
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/OralAndDentalHealth|0.4.0"
    * linkId = "fe05d868-aaed-4921-9d49-4e7746bbe143"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/OralAndDentalHealth|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Skin
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/Skin|0.4.0"
    * linkId = "64ec4c1c-0824-4b84-8d3f-40f6e066cb80"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/Skin|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Immunisation
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/Immunisation|0.4.0"
    * linkId = "595737cd-3a94-442b-8be6-ab461c3181d2"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/Immunisation|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Examination
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/Examination|0.4.0"
    * linkId = "3263611d-5813-4393-a660-d10166acd728"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/Examination|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Health Priorities Summary
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/HealthPrioritiesSummary|0.4.0"
    * linkId = "ada45623-5e86-49ea-a00b-be0699364281"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/HealthPrioritiesSummary|0.4.0] not available. Unable to display all questions."
    * type = #display
  // Finalising Health Check
  * item[+] 
    * extension[sdc-questionnaire-subQuestionnaire].valueCanonical = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/FinalisingHealthCheck|0.4.0"
    * linkId = "a6395946-872a-4f2e-b697-c74aa1ab9b8d"
    * text = "Sub-questionnaire [http://www.health.gov.au/assessments/mbs/715/BirthTo5/FinalisingHealthCheck|0.4.0] not available. Unable to display all questions."
    * type = #display
  