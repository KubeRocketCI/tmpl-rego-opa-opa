package global.policies

import rego.v1

#--- Add matchers for your policies here ---#

# To add a policy for a specific file
# you need to create a new 'match' rule
# which gets { "file": "a_file_path", "project_type": "a_type_of_project" }
# and returns a name of applicable policy for a given input

# POM policies
pom_project_types := {"maven"}

match contains "global.maven.pom" if {
	pom_project_types[input.project_type]
	input.file == "pom.xml"
}

match contains "global.maven.pom" if {
	pom_project_types[input.project_type]
	glob.match("**/pom.xml", ["/"], input.file)
}

# App config policies
app_config_project_types := {"maven", "gradle"}

match contains "global.spring.app_config" if {
	app_config_project_types[input.project_type]
	glob.match("**/app.y*ml", ["/"], input.file)
}

match contains "global.spring.app_config" if {
	app_config_project_types[input.project_type]
	glob.match("**/application.y*ml", ["/"], input.file)
}

# Deploy template policies
match contains "global.edp.deploy_template.security_context" if {
	glob.match("deploy-templates/*.y*ml", ["/"], input.file)
}

#--- Entrypoint ---#
get_file_policies contains file_policies if {
	file_policies := {file: policies |
		some file
		data.context.files[file]
		policies := [r | match[r] with input as {
			"file": replace(file, "\\", "/"), # handle paths from Windows
			"project_type": data.context.project_type,
		}]
	}
}
