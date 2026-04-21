# TP-aws

Ce dossier contient un TP Terraform pour AWS.

Le projet deploie :
- une instance EC2 Amazon Linux 2023
- une application open source conteneurisee (`benc-uk/nodejs-demoapp`)
- un conteneur Redis en dependance
- un bucket S3 avec upload du fichier `test-file.txt`

## Prerequis

- AWS CLI configuree avec des credentials valides
- Terraform installe

## Commandes

Depuis ce dossier :

```powershell
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Si vous utilisez un profil AWS specifique :

```powershell
terraform plan -var="aws_profile=nom_du_profil"
terraform apply -var="aws_profile=nom_du_profil"
```

## Verification

Une fois le deploiement termine :

```powershell
terraform output
```

Puis testez l'application dans le navigateur avec `application_url`.
