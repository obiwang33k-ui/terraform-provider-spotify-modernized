# Architecture

## Overview

This project demonstrates how Terraform can automate Spotify playlist creation by using a repaired version of the archived Spotify Terraform provider.

## High-Level Architecture

```text
Developer
    │
    ▼
Terraform CLI
    │
    ▼
Spotify Terraform Provider
    │
    ▼
Spotify OAuth Proxy
    │
    ▼
Spotify Web API
    │
    ▼
Spotify Account
```

## Component Descriptions

### Developer

Runs Terraform commands from the local workstation.

### Terraform CLI

Reads the Terraform configuration and calls the Spotify provider.

### Spotify Terraform Provider

Handles communication with Spotify's Web API.

This project contains a repaired version of the original provider.

### Spotify OAuth Proxy

Obtains OAuth access tokens and refreshes them automatically.

### Spotify Web API

Processes playlist requests.

### Spotify Account

Stores the playlists created by Terraform.

## Workflow

1. The developer runs `terraform apply`.
2. Terraform loads the repaired Spotify provider.
3. The provider authenticates using the OAuth proxy.
4. The provider sends requests to Spotify.
5. Spotify creates the playlist.
6. Terraform stores the playlist in its state.