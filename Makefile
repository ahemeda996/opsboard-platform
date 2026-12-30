.RECIPEPREFIX := >
TF := terraform -chdir=infra

.PHONY: init plan up down sweep

init:
>$(TF) init -backend-config=backend.hcl

plan:
>$(TF) plan

up:
>$(TF) apply

down:
>$(TF) destroy
>./sweep.sh

sweep:
>./sweep.sh
