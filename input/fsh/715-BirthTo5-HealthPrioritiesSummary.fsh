Alias: $LNC = http://loinc.org
Alias: $SCT = http://snomed.info/sct
Alias: $UCUM = http://unitsofmeasure.org

Instance: HealthPrioritiesSummary-BirthTo5
InstanceOf: Questionnaire
Usage: #example
Title: "Aboriginal and Torres Strait Islander Health Check (Infants and Preschool) - Health Priorities, Actions And Follow-Up Summary"
Description: "Health Priorities, Actions And Follow-Up Summary sub-questionnaire for Aboriginal and Torres Strait Islander Health Check (Infants and Preschool)."

//assemble expectation
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assemble-expectation"
  * valueCode = #assemble-child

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
    
//assemble context
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "age"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryCurrentPriorities"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryMedicalHistory"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryRegularMedications"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryAllergiesAdverseReactions"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryFamilyHistory"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummarySocialHistory"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryLearningDevelopment"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryHealthyEating"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryPhysicalActivityScreenTimeNotOlder"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryEyeHealth"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryEarHealthHearing"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryOralDentalHealth"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummarySkin"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryImmunisation"
* extension[+]
  * url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assembleContext"
  * valueString = "HealthPrioritiesSummaryExamination"

//R5 preadoption extensions
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/artifact-versionAlgorithm"
  * valueCoding
    * system = "http://hl7.org/fhir/version-algorithm"
    * code = #semver

* meta.profile[+] = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-render"
* meta.profile[+] = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-modular"
* meta.profile[+] = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-behave"
* url = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/HealthPrioritiesSummary"
* name = "HealthPrioritiesSummaryBirthTo5"
* title = "Aboriginal and Torres Strait Islander Health Check (Infants and Preschool) - Health Priorities, Actions And Follow-Up Summary"
* status = #draft
* experimental = false
* subjectType[+] = #Patient
* date = "2026-10-06"
* jurisdiction.coding = urn:iso:std:iso:3166#AU

* item[+]
  * extension[sdc-questionnaire-enableWhenExpression].valueExpression
    * language = #text/fhirpath
    * expression = "%age.exists()"
  * extension[sdc-questionnaire-shortText].valueString = "Health Priorities Summary" 
  * linkId = "e2c778e2-83df-40d5-89ea-f0f91b666b04"
  * text = "Health Priorities, Actions And Follow-Up Summary"
  * type = #group
  * repeats = false
  * item[+]
    * linkId = "f948fb81-48e9-4bc6-bf81-8d778ac4375a"
    * text = "The following information is a read-only collection of the 'Health priorities, actions and follow-up' sections entered in the previous tabs. Only sections where previous information entered will be displayed here."
    * type = #display 
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryCurrentPriorities.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Current priorities calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryCurrentPriorities"
    * linkId = "4b03d116-84ee-488c-b132-427472d21fcd"
    * text = "Current health/patient priorities"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryMedicalHistory.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Medical history calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryMedicalHistory"
    * linkId = "c848098c-85f3-487b-91af-01da4eba3aba"
    * text = "Medical history and current problems"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryRegularMedications.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Regular medications calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryRegularMedications"
    * linkId = "0c0a389e-c23a-4687-84d9-e00c5a258c7a"
    * text = "Regular medications"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryAllergiesAdverseReactions.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Allergies/adverse reactions calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryAllergiesAdverseReactions"
    * linkId = "34b7c4f3-c848-4dcb-ba9b-0b4c5ccd0785"
    * text = "Allergies/adverse reactions"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryFamilyHistory.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Family history Calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryFamilyHistory"
    * linkId = "f81c85c7-587e-47de-8b02-9c1eeee13949"
    * text = "Family history"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummarySocialHistory.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Social history calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummarySocialHistory"
    * linkId = "ad9b85fc-24fe-495d-a980-941e2ad16533"
    * text = "Social history"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryLearningDevelopment.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Learning and development calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryLearningDevelopment"
    * linkId = "9a88bdf6-e97a-4c54-96ff-1dad9701b5ab"
    * text = "Learning and development"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryHealthyEating.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Healthy eating calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryHealthyEating"
    * linkId = "6ef556cb-2a69-4d28-a6cf-b4866303a564"
    * text = "Healthy eating"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryPhysicalActivityScreenTimeNotOlder.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Physical activity and screen time calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryPhysicalActivityScreenTimeNotOlder"
    * linkId = "b7e32f62-a4e7-4419-a728-6addceefeb02"
    * text = "Physical activity and screen time"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryEyeHealth.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Eye health calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryEyeHealth"
    * linkId = "4b1bf353-a422-40fb-a6d3-42807ebf1a6a"
    * text = "Eye health"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryEarHealthHearing.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Ear health and hearing calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryEarHealthHearing"
    * linkId = "c292557b-2798-4b45-854d-58c20ecf8233"
    * text = "Ear health and hearing"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryOralDentalHealth.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Oral and dental health calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryOralDentalHealth"
    * linkId = "93c33ba0-e4cc-4e9d-978b-49f57ce4a5eb"
    * text = "Oral and dental health"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummarySkin.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Skin calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummarySkin"
    * linkId = "0ccc2bce-899f-42b0-9100-05e6874372a3"
    * text = "Skin"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryImmunisation.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Immunisation calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryImmunisation"
    * linkId = "8a33280b-19b9-4e0f-a26f-d9a0f95a7714"
    * text = "Immunisation"
    * type = #text
    * repeats = false 
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryExamination.exists()"
    * extension[sdc-questionnaire-calculatedExpression].valueExpression
      * description = "Examination calculation"
      * language = #text/fhirpath
      * expression = "%HealthPrioritiesSummaryExamination"
    * linkId = "a889034b-7942-460d-ada6-b728a9f57dc0"
    * text = "Examination"
    * type = #text
    * repeats = false 
    * readOnly = true
    