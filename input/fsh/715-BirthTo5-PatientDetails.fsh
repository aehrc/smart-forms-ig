Alias: $LNC = http://loinc.org
Alias: $SCT = http://snomed.info/sct
Alias: $UCUM = http://unitsofmeasure.org

Instance: PatientDetails-BirthTo5
InstanceOf: Questionnaire
Usage: #example
Title: "Aboriginal and Torres Strait Islander Health Check (Infants and Preschool) - Patient Details"
Description: "Patient Details sub-questionnaire for Aboriginal and Torres Strait Islander Health Check (Infants and Preschool)."

* contained[+] = YesNoNA
* contained[+] = AboriginalTorresStraitIslander
* contained[+] = PrimaryCarerParentGrandparent
* contained[+] = administrative-gender
* contained[+] = australian-pronouns-1
* contained[+] = gender-identity-response-1
* contained[+] = biological-sex-1
* contained[+] = australian-states-territories-2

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
  * valueString = "SexAtBirthCoding"

 //fhirpath variables
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "PostalAddress"
    * language = #text/fhirpath
    * expression = "%patient.address.where(type='postal')"
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/variable"
  * valueExpression
    * name = "HomeAddressNoFixedAddress"
    * language = #text/fhirpath
    * expression = "repeat(item).where(linkId='311d83bb-f22e-4f60-9b50-b6e38dd2059b').answer.value"

//R5 preadoption extensions
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/artifact-versionAlgorithm"
  * valueCoding
    * system = "http://hl7.org/fhir/version-algorithm"
    * code = #semver

* meta.profile[+] = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-render"
* meta.profile[+] = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-modular"
* meta.profile[+] = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-pop-exp"
* url = "http://www.health.gov.au/assessments/mbs/715/BirthTo5/PatientDetails"
* name = "PatientDetailsBirthTo5"
* title = "Aboriginal and Torres Strait Islander Health Check (Infants and Preschool) - Patient Details"
* status = #draft
* experimental = false
* subjectType[+] = #Patient
* date = "2026-10-06"
* jurisdiction.coding = urn:iso:std:iso:3166#AU

* item[+]
  * linkId = "5b224753-9365-44e3-823b-9c17e7394005"
  * text = "Patient details"
  * type = #group
  * repeats = false
  * item[+] //in-progress
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%resource.repeat(item).where(linkId='MarkComplete-32').answer.value = 'In progress' or %resource.repeat(item).where(linkId='MarkComplete-32').answer.value.empty()"
    * extension[questionnaire-itemControl].valueCodeableConcept = QuestionnaireItemControlExtended#context-display
    * linkId = "CD-in-progress-32"
    * text = "In progress"
      * extension[http://hl7.org/fhir/StructureDefinition/rendering-xhtml].valueString = "<div title=\"In progress\" xmlns=\"http://www.w3.org/1999/xhtml\">\r\n\t<div style=\"display: flex; flex-direction: row;\">\r\n\t\t<img width='24' height='24' src='data:image/svg+xml;base64,\r\n\t\tPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxZW0iIGhlaWdodD0iMWVtIiB2aWV3Qm94PSIwIDAgMjQgMjQiPjxwYXRoIGZpbGw9IiM3NTc1NzUiIGQ9Im0xNS44NCAxMC4ybC0xLjAxIDEuMDFsLTIuMDctMi4wM2wxLjAxLTEuMDJjLjItLjIxLjU0LS4yMi43OCAwbDEuMjkgMS4yNWMuMjEuMjEuMjIuNTUgMCAuNzlNOCAxMy45MWw0LjE3LTQuMTlsMi4wNyAyLjA4bC00LjE2IDQuMkg4di0yLjA5TTEzIDJ2MmM0LjM5LjU0IDcuNSA0LjUzIDYuOTYgOC45MkE4LjAxNCA4LjAxNCAwIDAgMSAxMyAxOS44OHYyYzUuNS0uNiA5LjQ1LTUuNTQgOC44NS0xMS4wM0MyMS4zMyA2LjE5IDE3LjY2IDIuNSAxMyAybS0yIDBjLTEuOTYuMTgtMy44MS45NS01LjMzIDIuMkw3LjEgNS43NGMxLjEyLS45IDIuNDctMS40OCAzLjktMS42OHYtMk00LjI2IDUuNjdBOS44MSA5LjgxIDAgMCAwIDIuMDUgMTFoMmMuMTktMS40Mi43NS0yLjc3IDEuNjQtMy45TDQuMjYgNS42N00yLjA2IDEzYy4yIDEuOTYuOTcgMy44MSAyLjIxIDUuMzNsMS40Mi0xLjQzQTguMDAyIDguMDAyIDAgMCAxIDQuMDYgMTNoLTJtNSA1LjM3bC0xLjM5IDEuMzdBOS45OTQgOS45OTQgMCAwIDAgMTEgMjJ2LTJhOC4wMDIgOC4wMDIgMCAwIDEtMy45LTEuNjNoLS4wNFoiLz48L3N2Zz4=' \r\n\t\tstyle=\"align-self: center;\"/>\r\n\t</div>\r\n</div>" 
    * type = #display
  * item[+] //complete
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%resource.repeat(item).where(linkId='MarkComplete-32').answer.value = 'Complete'"
    * extension[questionnaire-itemControl].valueCodeableConcept = QuestionnaireItemControlExtended#context-display
    * linkId = "CD-complete-32"
    * text = "Complete"
      * extension[http://hl7.org/fhir/StructureDefinition/rendering-xhtml].valueString = "<div title=\"Complete\" xmlns=\"http://www.w3.org/1999/xhtml\">\r\n\t<div style=\"display: flex; flex-direction: row;\">\r\n\t\t<img width='24' height='24' src='data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxZW0iIGhlaWdodD0iMWVtIiB2aWV3Qm94PSIwIDAgMjQgMjQiPjxwYXRoIGZpbGw9IiMyZTdkMzIiIGQ9Ik0yMCAxMmE4IDggMCAwIDEtOCA4YTggOCAwIDAgMS04LThhOCA4IDAgMCAxIDgtOGMuNzYgMCAxLjUuMTEgMi4yLjMxbDEuNTctMS41N0E5LjgyMiA5LjgyMiAwIDAgMCAxMiAyQTEwIDEwIDAgMCAwIDIgMTJhMTAgMTAgMCAwIDAgMTAgMTBhMTAgMTAgMCAwIDAgMTAtMTBNNy45MSAxMC4wOEw2LjUgMTEuNUwxMSAxNkwyMSA2bC0xLjQxLTEuNDJMMTEgMTMuMTdsLTMuMDktMy4wOVoiLz48L3N2Zz4='\r\n\t\tstyle=\"align-self: center;\"/>\r\n\t</div>\r\n</div>"
    * type = #display
  * item[+] //attention
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%resource.repeat(item).where(linkId='MarkComplete-32').answer.value = 'Attention required'"
    * extension[questionnaire-itemControl].valueCodeableConcept = QuestionnaireItemControlExtended#context-display
    * linkId = "CD-attention-32"
    * text = "Attention required"
      * extension[http://hl7.org/fhir/StructureDefinition/rendering-xhtml].valueString = "<div title=\"Attention required\" xmlns=\"http://www.w3.org/1999/xhtml\">\r\n\t<div style=\"display: flex; flex-direction: row;\">\r\n\t\t<img width='24' height='24' src='data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMDAgMTAwIj48Y2lyY2xlIGN4PSI1MCIgY3k9IjUwIiByPSI0MiIgZmlsbD0ibm9uZSIgc3Ryb2tlPSIjRkY4QzAwIiBzdHJva2Utd2lkdGg9IjkiLz48bGluZSB4MT0iNTAiIHkxPSIyOCIgeDI9IjUwIiB5Mj0iNjAiIHN0cm9rZT0iI0ZGOEMwMCIgc3Ryb2tlLXdpZHRoPSI5Ii8+PGNpcmNsZSBjeD0iNTAiIGN5PSI3NCIgcj0iNSIgZmlsbD0iI0ZGOEMwMCIvPjwvc3ZnPg=='\r\n\t\tstyle=\"align-self: center;\"/>\r\n\t</div>\r\n</div>"
    * type = #display
  * item[+]
    * linkId = "patientdetails-writebackinstruction"
    * text = "This section contains several read only, non-editable items. Updates to these items will need to be done in the patient record. The form can be repopulated to include any updates."
      * extension[http://hl7.org/fhir/StructureDefinition/rendering-xhtml].valueString = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><em>This section contains several read only, non-editable items. Updates to these items will need to be done in the patient record. The form can be repopulated to include any updates.</em></div>"
    * type = #display
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "(%patient.name.where(use='official').select((family | (given | prefix).join(' ')).join(', ').where($this != '') | text) | %patient.name.select((family | (given | prefix).join(' ')).join(', ').where($this != '') | text)).first()"
    * linkId = "17596726-34cf-4133-9960-7081e1d63558"
    * text = "Name"
    * type = #string
    * repeats = false
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "(%patient.name.where(use='usual').select((family | (given | prefix).join(' ')).join(', ').where($this != '') | text)).first()"
    * linkId = "57093a06-62f7-4b8b-8cb4-2c9f451ac851"
    * text = "Preferred name"
    * type = #string
    * repeats = false
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.extension.where(exists(url='http://hl7.org/fhir/StructureDefinition/individual-pronouns') and extension.where(url='period').value.end.empty()).extension.where(url='value').value.coding"
    * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#drop-down
    * linkId = "540b1034-7c9a-4aba-a9ef-afb77d445a58"
    * text = "Preferred pronouns"
    * type = #choice
    * repeats = false
    * readOnly = true
    * answerValueSet = "#australian-pronouns-1"
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.extension.where(exists(url='http://hl7.org/fhir/StructureDefinition/individual-genderIdentity') and extension.where(url='period').value.end.empty()).extension.where(url='value').value.coding"
    * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#drop-down
    * linkId = "f669a4fe-4818-429a-8847-d20da88d2bb3"
    * text = "Gender identity"
    * type = #choice
    * repeats = false
    * readOnly = true
    * answerValueSet = "#gender-identity-response-1"
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.gender"
    * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#radio-button
    * extension[http://hl7.org/fhir/StructureDefinition/questionnaire-hidden].valueBoolean = true
    * linkId = "418e4a02-de77-48a0-a92a-fe8fcc52b1aa"
    * text = "Administrative gender"
    * type = #choice
    * repeats = false
    * answerValueSet = "#administrative-gender"
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%SexAtBirthCoding"
    * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#drop-down
    * linkId = "56ef44bb-3d1d-4972-aad1-834b69185d61"
    * text = "Sex assigned at birth"
    * type = #choice
    * repeats = false
    * readOnly = true
    * answerValueSet = "#biological-sex-1"
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.birthDate"
    * linkId = "90ad8f16-16e4-4438-a7aa-b3189f510da2"
    * text = "Date of birth"
    * type = #date
    * repeats = false
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "iif(today().toString().select(substring(5,2) & substring(8,2)).toInteger() > %patient.birthDate.toString().select(substring(5,2) & substring(8,2)).toInteger(), today().toString().substring(0,4).toInteger() - %patient.birthDate.toString().substring(0,4).toInteger(), today().toString().substring(0,4).toInteger() - %patient.birthDate.toString().substring(0,4).toInteger() - 1)"
    * linkId = "e2a16e4d-2765-4b61-b286-82cfc6356b30"
    * text = "Age"
    * type = #integer
    * repeats = false
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.extension.where(url='http://hl7.org.au/fhir/StructureDefinition/indigenous-status').value"
    * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#radio-button
    * linkId = "8acde9f8-7a91-4f0c-9216-38531ec984ef"
    * text = "Aboriginal and/or Torres Strait Islander status"
    * type = #choice
    * repeats = false
    * readOnly = true
    * answerValueSet = "#AboriginalTorresStraitIslander"
  * item[+]
    * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#check-box
    * linkId = "c8852db9-efe9-4102-96db-cef3a8be0a5f"
    * text = "Parents/primary carer/s"
    * type = #choice
    * repeats = true
    * answerValueSet = "#PrimaryCarerParentGrandparent"
  * item[+]
    * extension[http://hl7.org/fhir/StructureDefinition/entryFormat].valueString = "Details"
    * linkId = "7089c48e-4216-4089-a548-034cd585e4da"
    * text = "Other family"
    * type = #string
    * repeats = true
  * item[+]
    * extension[http://hl7.org/fhir/StructureDefinition/entryFormat].valueString = "Details"
    * linkId = "42b1f5e0-bf4a-47d9-86a4-f2fe946ac01f"
    * text = "Other"
    * type = #string
    * repeats = true
  * item[+]
    * linkId = "06737e46-e880-4037-9a2c-bcd278cd70ba"
    * text = "Parents/primary carer/s details"    
    * type = #group
    * repeats = true
    * item[+]
      * linkId = "cc20ce96-af06-4cd7-aa9b-c2601a6169ad"
      * text = "Name of parent/primary carer"
      * type = #string
      * repeats = false 
    * item[+]
      * linkId = "372d79bb-9d0b-42d2-a98c-cbe332bd3745"
      * text = "Relationship to child"
      * type = #string
      * repeats = false
  * item[+]  
    * extension[sdc-questionnaire-itemPopulationContext].valueExpression
      * name = "HomeAddressRepeat"
      * language = #text/fhirpath
      * expression = "%patient.address.where(all(use='home' and (type.empty() or type!='postal')))"
    * linkId = "f1262ade-843c-4eba-a86d-51a9c97d134b"
    * text = "Home address"
    * type = #group
    * repeats = false
    * readOnly = true
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%HomeAddressRepeat.extension('http://hl7.org.au/fhir/StructureDefinition/no-fixed-address').value"
      * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#check-box
      * linkId = "311d83bb-f22e-4f60-9b50-b6e38dd2059b"
      * text = "No fixed address"
      * type = #boolean
      * repeats = false
    * item[+]
      * extension[sdc-questionnaire-enableWhenExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%HomeAddressNoFixedAddress.empty() or %HomeAddressNoFixedAddress = false"
      * linkId = "4e0dc185-f83e-4027-b7a8-ecb543d42c6d"
      * text = "Home address"
        * extension[+]
          * url = Canonical(QuestionnaireItemTextHidden)
          * valueBoolean = true
      * type = #group
      * repeats = true
      * item[+]
        * extension[sdc-questionnaire-initialExpression].valueExpression
          * language = #text/fhirpath
          * expression = "%HomeAddressRepeat.select(line.join(', '))"
        * linkId = "2fee2d51-7828-4178-b8c1-35edd32ba338"
        * text = "Street address"
        * type = #string
        * repeats = false
      * item[+]
        * extension[sdc-questionnaire-initialExpression].valueExpression
          * language = #text/fhirpath
          * expression = "%HomeAddressRepeat.city"
        * linkId = "ddb65ed1-f4b2-4730-af2a-2f98bc73c76f"
        * text = "City"
        * type = #string
        * repeats = false
      * item[+]
        * extension[sdc-questionnaire-initialExpression].valueExpression
          * language = #text/fhirpath
          * expression = "%HomeAddressRepeat.state"
        * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#drop-down
        * linkId = "d9a1236c-8d6e-4f20-a12a-9d5de5a1d0f6"
        * text = "State"
        * type = #choice
        * answerValueSet = "#australian-states-territories-2"
        * repeats = false
      * item[+]
        * extension[sdc-questionnaire-initialExpression].valueExpression
          * language = #text/fhirpath
          * expression = "%HomeAddressRepeat.postalCode"
        * extension[targetConstraint].extension[key].valueId = "shc-que-postcode-1"
        * extension[targetConstraint].extension[severity].valueCode = #warning
        * extension[targetConstraint].extension[expression].valueExpression.language = #text/fhirpath
        * extension[targetConstraint].extension[expression].valueExpression.expression = "%resource.repeat(item).where(linkId='3f61a1ea-1c74-4f52-8519-432ce861a74f').answer.all(value.matches('^[0-9]{4}$'))"
        * extension[targetConstraint].extension[human].valueString = "Postcode must be 4 digits"
        * extension[http://hl7.org/fhir/StructureDefinition/entryFormat].valueString = "####"
        * linkId = "3f61a1ea-1c74-4f52-8519-432ce861a74f"
        * text = "Postcode"
        * type = #string
        * repeats = false
  * item[+]
    * extension[sdc-questionnaire-itemPopulationContext].valueExpression
      * name = "PostalAddressRepeat"
      * language = #text/fhirpath
      * expression = "%patient.address.where(type='postal')"
    * extension[sdc-questionnaire-enableWhenExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%PostalAddress.exists()"
    * linkId = "edc081ea-b5ba-4234-9234-8ee598c2f95f"
    * text = "Postal address"
    * type = #group
    * repeats = true
    * readOnly = true
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%PostalAddressRepeat.use"
      * linkId = "622970f1-3cf1-4f0a-bf05-b00a08046eba"
      * text = "Purpose of use"
      * type = #string
      * repeats = false
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%PostalAddressRepeat.select(line.join(', '))"
      * linkId = "2e8437cd-5ea0-4d44-8ab2-d2aa9ef18ba7"
      * text = "Street address"
      * type = #string
      * repeats = false
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%PostalAddressRepeat.city"
      * linkId = "2bde25e5-2c4c-4c0c-b6f3-c6859535a764"
      * text = "City"
      * type = #string
      * repeats = false
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%PostalAddressRepeat.state"
      * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#drop-down
      * linkId = "b41a8b11-8dbf-4999-9d0a-71d39240fed1"
      * text = "State"
      * type = #choice
      * answerValueSet = "#australian-states-territories-2"
      * repeats = false
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%PostalAddressRepeat.postalCode"
      * extension[targetConstraint].extension[key].valueId = "shc-que-postcode-2"
      * extension[targetConstraint].extension[severity].valueCode = #warning
      * extension[targetConstraint].extension[expression].valueExpression.language = #text/fhirpath
      * extension[targetConstraint].extension[expression].valueExpression.expression = "%resource.repeat(item).where(linkId='28b58e50-2a04-4192-9655-efc8d72f32fa').answer.all(value.matches('^[0-9]{4}$'))"
      * extension[targetConstraint].extension[human].valueString = "Postcode must be 4 digits"
      * extension[http://hl7.org/fhir/StructureDefinition/entryFormat].valueString = "####"
      * linkId = "28b58e50-2a04-4192-9655-efc8d72f32fa"
      * text = "Postcode"
      * type = #string
      * repeats = false    
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.telecom.where(system = 'phone' and use = 'home').value"
    * linkId = "9541f0b0-f5ba-4fe7-a8e9-ad003cef897b"
    * text = "Home phone"
    * type = #string
    * repeats = true
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.telecom.where(system = 'phone' and use = 'mobile').value"
    * linkId = "4037a02b-4a85-40e0-9be6-5b17df1aac56"
    * text = "Mobile phone"
    * type = #string
    * repeats = true
    * readOnly = true
  * item[+]
    * extension[sdc-questionnaire-itemPopulationContext].valueExpression
      * name = "EmergencyContactRepeat"
      * language = #text/fhirpath
      * expression = "%patient.contact.where(relationship.coding.exists(code = 'C'))"
    * linkId = "c22390d3-1be6-4fd1-b775-6443b7239a6b"
    * text = "Emergency contact"
    * type = #group
    * repeats = true
    * readOnly = true
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%EmergencyContactRepeat.name.select((family | (given | prefix).join(' ')).join(', ').where($this != '') | text)"
      * linkId = "d7f2dd75-20c8-480f-8c22-71d604ebee8d"
      * text = "Name"
      * type = #string
      * repeats = false
    * item[+]
      * linkId = "aa35d559-f45b-4d35-9453-dd02e4a790f3"
      * text = "Relationship to child"
      * type = #string
      * repeats = false  
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%EmergencyContactRepeat.telecom.value"
      * linkId = "626e3723-6310-4b99-81c1-525676b027c8"
      * text = "Phone"
      * type = #string
      * repeats = true
  * item[+]
    * extension[sdc-questionnaire-itemPopulationContext].valueExpression
      * name = "MedicareNumberRepeat"
      * language = #text/fhirpath
      * expression = "%patient.identifier.where(type.coding.exists(system='http://terminology.hl7.org/CodeSystem/v2-0203' and code='MC'))"
    * linkId = "df1475ea-bf7e-4bf0-a69f-7f9608c3ed3c"
    * text = "Medicare number"
    * type = #group
    * repeats = true
    * readOnly = true
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%MedicareNumberRepeat.value.substring(0,10)"
      * extension[targetConstraint].extension[key].valueId = "shc-que-medicarecardnumber-1"
      * extension[targetConstraint].extension[severity].valueCode = #warning
      * extension[targetConstraint].extension[expression].valueExpression.language = #text/fhirpath
      * extension[targetConstraint].extension[expression].valueExpression.expression = "%resource.repeat(item).where(linkId='eb2a59ed-9632-4df1-b5b1-1e85c3b4b7cf').answer.all(value.matches('^[0-9]{10}$'))"
      * extension[targetConstraint].extension[human].valueString = "Medicare card number must be 10 digits"
      * linkId = "eb2a59ed-9632-4df1-b5b1-1e85c3b4b7cf"
      * text = "Number"
      * type = #string
      * repeats = false
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%MedicareNumberRepeat.value.substring(10,1)"
      * extension[targetConstraint].extension[key].valueId = "shc-que-medicarecardnumber-2"
      * extension[targetConstraint].extension[severity].valueCode = #warning
      * extension[targetConstraint].extension[expression].valueExpression.language = #text/fhirpath
      * extension[targetConstraint].extension[expression].valueExpression.expression = "%resource.repeat(item).where(linkId='d6253253-a124-494e-a1d8-7ce02c69ec11').answer.all(value.matches('^[0-9]{1}$'))"
      * extension[targetConstraint].extension[human].valueString = "Medicare card reference number must be 1 digit"
      * linkId = "d6253253-a124-494e-a1d8-7ce02c69ec11"
      * text = "Reference number"
      * type = #string
      * repeats = false
    * item[+]
      * extension[sdc-questionnaire-initialExpression].valueExpression
        * language = #text/fhirpath
        * expression = "%MedicareNumberRepeat.period.end.toString()"
      * linkId = "c520e213-5313-42c3-860a-d30206620290"
      * text = "Expiry"
      * type = #string
      * repeats = false
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.identifier.where(type.coding.exists(system='http://terminology.hl7.org/CodeSystem/v2-0203' and code='PEN')).value"
    * linkId = "c1e4e967-c0aa-4280-b5d4-ab1f375ed9ac"
    * text = "Pensioner Card Number"
    * type = #string
    * repeats = false
    * readOnly = true
    * maxLength = 10
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.identifier.where(type.coding.exists(system='http://terminology.hl7.org/CodeSystem/v2-0203' and code='HC')).value"
    * linkId = "a7e97574-3cea-4dfa-bef2-2665e7748364"
    * text = "Health Care Card Number"
    * type = #string
    * repeats = false
    * readOnly = true
    * maxLength = 10
  * item[+]
    * extension[sdc-questionnaire-initialExpression].valueExpression
      * language = #text/fhirpath
      * expression = "%patient.extension.where(url='http://hl7.org.au/fhir/StructureDefinition/closing-the-gap-registration').value"
    * linkId = "83814495-3a81-43f4-88df-42186cce516a"
    * text = "Registered for Closing the Gap PBS Co-payment Measure (CTG)"
    * type = #boolean
    * repeats = false
    * readOnly = true
  * item[+]
    * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#radio-button
    * extension[questionnaire-choiceOrientation].valueCode = #horizontal
    * linkId = "e63547c6-1623-412f-963f-5f1ebf23563f"
    * text = "Child has a birth certificate"
    * type = #choice
    * repeats = false
    * answerValueSet = "#YesNoNA" 
  * item[+]
    * linkId = "2bfe50cb-7913-4f31-bce2-763c17ff8b1a"
    * text = "National Disability Insurance Scheme"
    * type = #group
    * repeats = false
    * item[+]
      * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#radio-button
      * extension[questionnaire-choiceOrientation].valueCode = #horizontal
      * linkId = "924b4500-53ac-4c4e-831b-7ab5569ff981"
      * text = "Registered for NDIS"
      * type = #choice
      * repeats = false
      * answerValueSet = "#YesNoNA"
    * item[+]
      * linkId = "7379a0fd-d95b-4ecb-a781-9f43d1394f10"
      * text = "NDIS Number"
      * type = #string
      * enableWhen[+]
        * question = "924b4500-53ac-4c4e-831b-7ab5569ff981"
        * operator = #=
        * answerCoding = http://terminology.hl7.org/CodeSystem/v2-0136#Y
      * repeats = false
  * item[+]
    * linkId = "3494631c-6b56-46dc-abf7-a17bfc1d025f"
    * text = "Providers"
    * type = #group
    * repeats = false
    * item[+]
      * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#radio-button
      * extension[questionnaire-choiceOrientation].valueCode = #horizontal
      * linkId = "41210be5-d441-4c44-b9c2-8dd94a44cbb4"
      * text = "Are name and contact details of other key providers (eg case workers, support services) up to date?"
      * type = #choice
      * repeats = false
      * answerValueSet = "#YesNoNA"
    * item[+]
      * linkId = "6733d6ec-5b6b-4ee2-a21e-0e9474c2b22b"
      * text = "Details"
      * type = #text
      * repeats = false

  * item[+]
    * linkId = "patientdetails-section-end-divider"
    * text.extension[http://hl7.org/fhir/StructureDefinition/rendering-xhtml].valueString = "<div xmlns=\"http://www.w3.org/1999/xhtml\" style=\"border-top: 1px solid #ccc;\"></div>"
    * type = #display
  * item[+]
    * extension[questionnaire-itemControl].valueCodeableConcept = http://hl7.org/fhir/questionnaire-item-control#radio-button
    * linkId = "MarkComplete-32"
    * text = "Section completion status"
    * type = #choice
    * repeats = false
    * answerOption[+].valueString = "Complete"
      * extension[http://hl7.org/fhir/StructureDefinition/rendering-xhtml].valueString = "<div xmlns=\"http://www.w3.org/1999/xhtml\">\r\n\t<div style=\"display: flex; flex-direction: row;\">Complete&nbsp;\r\n\t\t<img width='19' height='19' src='data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxZW0iIGhlaWdodD0iMWVtIiB2aWV3Qm94PSIwIDAgMjQgMjQiPjxwYXRoIGZpbGw9IiMyZTdkMzIiIGQ9Ik0yMCAxMmE4IDggMCAwIDEtOCA4YTggOCAwIDAgMS04LThhOCA4IDAgMCAxIDgtOGMuNzYgMCAxLjUuMTEgMi4yLjMxbDEuNTctMS41N0E5LjgyMiA5LjgyMiAwIDAgMCAxMiAyQTEwIDEwIDAgMCAwIDIgMTJhMTAgMTAgMCAwIDAgMTAgMTBhMTAgMTAgMCAwIDAgMTAtMTBNNy45MSAxMC4wOEw2LjUgMTEuNUwxMSAxNkwyMSA2bC0xLjQxLTEuNDJMMTEgMTMuMTdsLTMuMDktMy4wOVoiLz48L3N2Zz4='\r\n\t\tstyle=\"align-self: center;\"/>\r\n\t</div>\r\n</div>"
    * answerOption[+].valueString = "In progress"      
      * extension[http://hl7.org/fhir/StructureDefinition/rendering-xhtml].valueString = "<div xmlns=\"http://www.w3.org/1999/xhtml\">\r\n\t<div style=\"display: flex; flex-direction: row;\">In progress&nbsp;\r\n\t\t<img width='20' height='20' src='data:image/svg+xml;base64,\r\n\t\tPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxZW0iIGhlaWdodD0iMWVtIiB2aWV3Qm94PSIwIDAgMjQgMjQiPjxwYXRoIGZpbGw9IiM3NTc1NzUiIGQ9Im0xNS44NCAxMC4ybC0xLjAxIDEuMDFsLTIuMDctMi4wM2wxLjAxLTEuMDJjLjItLjIxLjU0LS4yMi43OCAwbDEuMjkgMS4yNWMuMjEuMjEuMjIuNTUgMCAuNzlNOCAxMy45MWw0LjE3LTQuMTlsMi4wNyAyLjA4bC00LjE2IDQuMkg4di0yLjA5TTEzIDJ2MmM0LjM5LjU0IDcuNSA0LjUzIDYuOTYgOC45MkE4LjAxNCA4LjAxNCAwIDAgMSAxMyAxOS44OHYyYzUuNS0uNiA5LjQ1LTUuNTQgOC44NS0xMS4wM0MyMS4zMyA2LjE5IDE3LjY2IDIuNSAxMyAybS0yIDBjLTEuOTYuMTgtMy44MS45NS01LjMzIDIuMkw3LjEgNS43NGMxLjEyLS45IDIuNDctMS40OCAzLjktMS42OHYtMk00LjI2IDUuNjdBOS44MSA5LjgxIDAgMCAwIDIuMDUgMTFoMmMuMTktMS40Mi43NS0yLjc3IDEuNjQtMy45TDQuMjYgNS42N00yLjA2IDEzYy4yIDEuOTYuOTcgMy44MSAyLjIxIDUuMzNsMS40Mi0xLjQzQTguMDAyIDguMDAyIDAgMCAxIDQuMDYgMTNoLTJtNSA1LjM3bC0xLjM5IDEuMzdBOS45OTQgOS45OTQgMCAwIDAgMTEgMjJ2LTJhOC4wMDIgOC4wMDIgMCAwIDEtMy45LTEuNjNoLS4wNFoiLz48L3N2Zz4=' \r\n\t\tstyle=\"align-self: center;\"/>\r\n\t</div>\r\n</div>"
    * answerOption[+].valueString = "Attention required"
      * extension[http://hl7.org/fhir/StructureDefinition/rendering-xhtml].valueString = "<div xmlns=\"http://www.w3.org/1999/xhtml\">\r\n\t<div style=\"display: flex; flex-direction: row;\">Attention required&nbsp;\r\n\t\t<img width='19' height='19' src='data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMDAgMTAwIj48Y2lyY2xlIGN4PSI1MCIgY3k9IjUwIiByPSI0MiIgZmlsbD0ibm9uZSIgc3Ryb2tlPSIjRkY4QzAwIiBzdHJva2Utd2lkdGg9IjkiLz48bGluZSB4MT0iNTAiIHkxPSIyOCIgeDI9IjUwIiB5Mj0iNjAiIHN0cm9rZT0iI0ZGOEMwMCIgc3Ryb2tlLXdpZHRoPSI5Ii8+PGNpcmNsZSBjeD0iNTAiIGN5PSI3NCIgcj0iNSIgZmlsbD0iI0ZGOEMwMCIvPjwvc3ZnPg=='\r\n\t\tstyle=\"align-self: center;\"/>\r\n\t</div>\r\n</div>"

