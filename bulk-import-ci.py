import json
import os
import requests
import subprocess
import sys
import platform

formsServerEndpoint = "https://smartforms.csiro.au/api/fhir"
implementationGuideOutputDirectory = "output"

# Define assembly instructions roots and the assembled questionnaires they produce,
# keyed by the target name accepted on the command line
assemblyTargets = {
    "all-ages": (
        "Questionnaire/AssemblyInstructions",
        "Questionnaire/AboriginalTorresStraitIslanderHealthCheck",
    ),
    "birthto5": (
        "Questionnaire/AssemblyInstructions-BirthTo5",
        "Questionnaire/AboriginalTorresStraitIslanderHealthCheck-BirthTo5",
    ),
}
assembledQuestionnaireReferences = [assembled for _, assembled in assemblyTargets.values()]

if platform.system() == "Windows":
    # ANSI doesn't work on Windows
    HEADER = ''
    ERROR_RED = ''
    WARNING_YELLOW = ''
    OK_GREEN = ''
    INFO_BLUE = ''
    END_C = ''
else:
    # Define colors for console output
    HEADER = '\033[95m'
    ERROR_RED = '\033[91m'
    WARNING_YELLOW = '\033[93m'
    OK_GREEN = '\033[92m'
    INFO_BLUE = '\033[94m'
    END_C = '\033[0m'


HEADERS = {"Content-Type": "application/json"}

# Print out more information if an error occurred
def printErrorAdditionalDetails(e):
    print(f"{ERROR_RED}*** Additional error details: ***{END_C}")
    if e.response is not None:
        print(f"{ERROR_RED}Status Code: {e.response.status_code}{END_C}")
        print(f"{ERROR_RED}Reason: {e.response.reason}{END_C}")
        print(f"{ERROR_RED}Response Text: {e.response.text}{END_C}")
    else:
        print(f"{ERROR_RED}No additional error information available.{END_C}")
    print()

# Get questionnaire resources from a defined output directory
def getQuestionnairesFromLocalIg():
    questionnaires = {}
    implementationGuide = None

    for file in os.listdir(implementationGuideOutputDirectory):
        if file.startswith("Questionnaire") and file.endswith(".json"):
            file_path = os.path.join(implementationGuideOutputDirectory, file)

            # Open and process the JSON file
            with open(file_path, "r", encoding="utf-8") as json_file:
                resource = json.load(json_file)

                # Construct reference name
                reference = file.replace(
                    "Questionnaire-", "Questionnaire/"
                ).replace(".json", "")

                # Store reference and resource in dict
                questionnaires[reference] = resource

        if file.startswith("ImplementationGuide-") and file.endswith(".json"):
            file_path = os.path.join(implementationGuideOutputDirectory, file)

            # Open and process the JSON file
            with open(file_path, "r", encoding="utf-8") as json_file:
                implementationGuide = json.load(json_file)
    return questionnaires, implementationGuide

# References of an assembly root and the subquestionnaires it pulls in
def getRootAndSubquestionnaireReferences(questionnaires, assemblyInstructionsReference):
    root = questionnaires[assemblyInstructionsReference]
    subquestionnaireUrls = set()
    for item in root["item"]:
        for subItem in item.get("item", []):
            for extension in subItem.get("extension", []):
                if extension["url"].endswith("/sdc-questionnaire-subQuestionnaire"):
                    subquestionnaireUrls.add(extension["valueCanonical"].split("|")[0])

    references = {assemblyInstructionsReference}
    for reference, questionnaire in questionnaires.items():
        if questionnaire.get("url") in subquestionnaireUrls:
            references.add(reference)
    return references


# update server's root and subquestionnaire with PUT requests
# referencesToUpload limits the upload to those references; None uploads every questionnaire in the IG
def updateRootAndSubquestionnaires(questionnaires, implementationGuide, referencesToUpload=None):
    # Iterate all resources in implementation guide
    for resource in implementationGuide["definition"]["resource"]:
        reference = resource["reference"]["reference"]

        if reference.startswith("Questionnaire/"):
            # skip assembled questionnaires' references because they don't exist yet
            if reference in assembledQuestionnaireReferences:
                continue

            if referencesToUpload is not None and reference not in referencesToUpload:
                continue

            # use resources' reference from IG as key to access earlier stored questionaires
            questionnaireToBeUpdated = questionnaires[reference]

            try:
                response = requests.put(
                    f"{formsServerEndpoint}/{reference}",
                    json=questionnaireToBeUpdated,
                    headers=HEADERS,
                )
                response.raise_for_status()

                # Check the response status code
                if str(response.status_code).startswith("2"):
                    print(
                        f"{OK_GREEN}PUT request for {reference} successful at {formsServerEndpoint}: {response.status_code} OK{END_C}"
                    )
                else:
                    print(
                        f"{ERROR_RED}ERROR: PUT request for {reference} failed at {formsServerEndpoint}: {response.status_code} ERR {END_C}"
                    )

            except KeyError as e:
                print(
                    f"{ERROR_RED}ERROR: Fail to find {reference} in local files, questionnaire not updated in server. {END_C}"
                )
                printErrorAdditionalDetails(e)
            except requests.exceptions.HTTPError as e:
                print(f"{ERROR_RED}ERROR: HTTP ERROR THROWN:{END_C}", e, '\n')
                printErrorAdditionalDetails(e)
            except Exception as e:
                print(f"{ERROR_RED}ERROR: An error occurred, details:{END_C}", e, '\n')
                printErrorAdditionalDetails(e)




def assembleQuestionnaire(questionnaires, assemblyInstructionsReference):
    rootQuestionnaire = questionnaires[assemblyInstructionsReference]
    assembleInputParams = {
        "resourceType": "Parameters",
        "parameter": [{"name": "questionnaire", "resource": rootQuestionnaire}],
    }

    try:
        response = requests.post(
            f"{formsServerEndpoint}/Questionnaire/$assemble", json=assembleInputParams
        )
        response.raise_for_status()

        # Check the response status code
        if str(response.status_code).startswith("2"):
            print(
                f"{OK_GREEN}POST request Questionnaire/$assemble successful at {formsServerEndpoint}: {response.status_code} OK{END_C}"
            )
            assembleOutputParams = response.json()

            # Return bare questionnaire
            if assembleOutputParams["resourceType"] == "Questionnaire":
                return assembleOutputParams

            # Output params is not a bare questionnaire
            try:
                assembledQuestionnaire = assembleOutputParams["parameter"][0][
                    "resource"
                ]
                return assembledQuestionnaire
            except Exception as e:
                print(
                    f"{ERROR_RED}ERROR: Unable to retrieve assembled questionnaire from output parameters{END_C}",
                    e, '\n'
                )
                printErrorAdditionalDetails(e)

        else:
            print(
                f"{ERROR_RED}ERROR: $assemble failed with status code at {formsServerEndpoint}: {response.status_code} ERR {END_C}"
            )

    except requests.exceptions.HTTPError as e:
        print(f"{ERROR_RED}ERROR: HTTP ERROR THROWN:{END_C}",e, '\n')
        printErrorAdditionalDetails(e)
    except Exception as e:
        print(f"{ERROR_RED}ERROR: An error occurred, details:", e, '\n')
        printErrorAdditionalDetails(e)

    return None


# update assembled questionnaire on server
def updateAssembledQuestionnaire(questionnaire, assembledQuestionnaireReference):
    headers = {"Content-Type": "application/json"}

    questionnaire["id"] = assembledQuestionnaireReference.replace("Questionnaire/", "")

    try:
        response = requests.put(
            f"{formsServerEndpoint}/{assembledQuestionnaireReference}",
            json=questionnaire,
            headers=HEADERS,
        )
        response.raise_for_status()

        # Check the response status code
        if str(response.status_code).startswith("2"):
            print(
                f"{OK_GREEN}PUT request for {assembledQuestionnaireReference} successful at {formsServerEndpoint}: {response.status_code} OK{END_C}"
            )
        else:
            print(
                f"{ERROR_RED}ERROR: PUT request for {assembledQuestionnaireReference} failed at {formsServerEndpoint}: {response.status_code} ERR{END_C}"
            )

    except requests.exceptions.HTTPError as e:
        print(f"{ERROR_RED}ERROR: HTTP ERROR THROWN:{END_C}",e, '\n')
        printErrorAdditionalDetails(e)
    except Exception as e:
        print(f"{ERROR_RED}ERROR: An error occurred, details:", e, '\n')
        printErrorAdditionalDetails(e)


# Main function
def main():
    if (
        len(sys.argv) not in (2, 3)
        or sys.argv[1] not in ("skip", "build")
        or (len(sys.argv) == 3 and sys.argv[2] not in assemblyTargets)
    ):
        print(f"Run {INFO_BLUE}python bulk-import-ci.py build{END_C} to run _genonce.sh before running the bulk import.")
        print(f"Run {INFO_BLUE}python bulk-import-ci.py skip{END_C} to run the bulk import only.")
        print(f"Add a target ({', '.join(assemblyTargets)}) to upload and assemble only that questionnaire, e.g. {INFO_BLUE}python bulk-import-ci.py skip birthto5{END_C}")
        return

    selectedTargets = [sys.argv[2]] if len(sys.argv) == 3 else list(assemblyTargets)


    if (sys.argv[1] == "skip"):
        print(f"{HEADER}Skipping IG build...{END_C}")
    else:
        print(f"{HEADER}Running _genonce.sh...{END_C}")
        subprocess.run(["./_genonce.sh"], shell=True)
        print(f"New IG built locally in /output.\n")

    # get questionnaires from directory
    print(f"{HEADER}Reading questionnaires from /output...{END_C}")
    questionnaires, implementationGuide = getQuestionnairesFromLocalIg()

    if len(questionnaires) == 0:
        print(f"{WARNING_YELLOW}WARNING: No questionnaires found, exiting.{END_C}")
        return


    # update server's root and subquestionnaire with PUT requests
    referencesToUpload = None
    if len(selectedTargets) == 1:
        assemblyInstructionsReference = assemblyTargets[selectedTargets[0]][0]
        if assemblyInstructionsReference not in questionnaires:
            print(f"{ERROR_RED}ERROR: {assemblyInstructionsReference} not found in /output, exiting.{END_C}")
            return
        referencesToUpload = getRootAndSubquestionnaireReferences(questionnaires, assemblyInstructionsReference)
        print(f"{HEADER}Uploading {len(referencesToUpload)} questionnaires for target '{selectedTargets[0]}'...{END_C}")
    else:
        print(f"{HEADER}Uploading subquestionnaires...{END_C}")
    updateRootAndSubquestionnaires(questionnaires, implementationGuide, referencesToUpload)

    for target in selectedTargets:
        assemblyInstructionsReference, assembledQuestionnaireReference = assemblyTargets[target]
        if assemblyInstructionsReference not in questionnaires:
            print(
                f"{WARNING_YELLOW}WARNING: {assemblyInstructionsReference} not found in /output, skipping its assembly.{END_C}"
            )
            continue

        # assemble questionnaire
        print(f"{HEADER}Asssembling subquestionnaires for {assemblyInstructionsReference}...{END_C}")
        assembledQuestionnaire = assembleQuestionnaire(questionnaires, assemblyInstructionsReference)

        # update assembled questionnaire
        print(f"{HEADER}Uploading assembled questionnaire {assembledQuestionnaireReference}...{END_C}")
        if assembledQuestionnaire != None:
            updateAssembledQuestionnaire(assembledQuestionnaire, assembledQuestionnaireReference)
    print(f"{HEADER}Bulk import done. Exiting.{END_C}")


# Entry point of script
if __name__ == "__main__":
    main()
