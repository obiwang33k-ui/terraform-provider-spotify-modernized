# Changelog

All notable changes to this project will be documented here.

## [1.0.0] - 2026-07-14

### Added

- Working Terraform configuration for creating Spotify playlists.
- Local development build of the Spotify Terraform provider.
- Documentation for setup, installation, and troubleshooting.
- Secret protection through `.gitignore`.

### Changed

- Updated playlist creation endpoint from `/users/{user_id}/playlists` to `/me/playlists`.
- Updated playlist item endpoint from `/playlists/{playlist_id}/tracks` to `/playlists/{playlist_id}/items`.
- Updated playlist item read endpoint from `/playlists/{playlist_id}/tracks` to `/playlists/{playlist_id}/items`.
- Updated Go dependencies for modern toolchain compatibility.

### Fixed

- `CreatePlaylist: Forbidden`
- `AddTracksToPlaylist: Forbidden`
- `GetPlaylistTracks: Forbidden`
- Protobuf build failure with modern Go