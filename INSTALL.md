# Installation Guide

## Prerequisites

- macOS or Linux
- Homebrew
- Terraform 1.15+
- Go 1.26+
- Docker Desktop
- Git
- VS Code
- Spotify Premium account
- Spotify Developer account

## Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/spotify-terraform-fixed.git
cd spotify-terraform-fixed
```

## Build the provider

```bash
cd provider-source/terraform-provider-spotify
go mod tidy
go build
```

## Configure Terraform

Create a `~/.terraformrc` file with a development override that points to the compiled provider.

## Configure Spotify

Create a Spotify Developer application and configure the redirect URI.

## Initialize Terraform

```bash
cd terraform
terraform init
terraform plan
terraform apply
```