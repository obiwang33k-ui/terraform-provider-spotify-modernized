# Spotify Terraform Provider — Modernized

## Overview

This project modernizes the original HashiCorp Spotify Terraform tutorial after Spotify Web API changes caused the archived provider to stop working.

The project demonstrates how to:

- Authenticate with Spotify
- Build a custom Terraform provider
- Repair deprecated Spotify API endpoints
- Create Spotify playlists using Terraform
- Maintain and rebuild an archived open-source provider

## Architecture

![Spotify Terraform Architecture](docs/images/spotify-terraform-architecture.png)

## Technologies

- Terraform
- Go
- Spotify Web API
- OAuth 2.0
- Node.js
- Docker
- Git
- VS Code

## Project Structure

```text
spotify-terraform-fixed/
├── README.md
├── INSTALL.md
├── FIXES.md
├── CHANGELOG.md
├── LICENSE
├── docs/
│   ├── architecture.md
│   └── images/
├── provider-source/
│   └── terraform-provider-spotify/
├── screenshots/
└── terraform/
    ├── main.tf
    ├── provider.tf
    └── variables.tf
```

## What Was Fixed

The archived provider used Spotify API endpoints that were retired or renamed.

### Playlist creation

Old:

```text
POST /users/{user_id}/playlists
```

New:

```text
POST /me/playlists
```

### Add playlist items

Old:

```text
POST /playlists/{playlist_id}/tracks
```

New:

```text
POST /playlists/{playlist_id}/items
```

### Read playlist items

Old:

```text
GET /playlists/{playlist_id}/tracks
```

New:

```text
GET /playlists/{playlist_id}/items
```

## Result

Terraform successfully creates and manages a Spotify playlist using the repaired local provider.

## Attribution

This project is based on the archived
[`conradludgate/terraform-provider-spotify`](https://github.com/conradludgate/terraform-provider-spotify)
project.

It preserves credit to the original author while adding compatibility updates for current Spotify Web API endpoints.

## License

This project is licensed under the MIT License.