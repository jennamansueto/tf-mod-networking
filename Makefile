.PHONY: fmt validate

fmt:
	terraform fmt -recursive .

validate:
	terraform fmt -check -recursive .
	terraform init -backend=false
	terraform validate
