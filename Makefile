.RECIPEPREFIX := >
TF := terraform -chdir=infra

.PHONY: init plan up down sweep

init:
>$(TF) init -backend-config=backend.hcl

plan:
>$(TF) plan

up:
>$(TF) apply
>aws eks update-kubeconfig --name opsboard --region us-east-1
>kubectl get nodes

down:
>$(TF) destroy
>./sweep.sh

sweep:
>./sweep.sh
