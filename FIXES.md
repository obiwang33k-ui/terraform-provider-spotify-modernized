# Provider Fixes

## Why the original project stopped working

The original provider used Spotify Web API endpoints that were later retired or renamed.

## Changes made

### Playlist creation

Old endpoint:

```text
POST /users/{user_id}/playlists
```

New endpoint:

```text
POST /me/playlists
```

### Add playlist items

Old endpoint:

```text
POST /playlists/{playlist_id}/tracks
```

New endpoint:

```text
POST /playlists/{playlist_id}/items
```

### Read playlist items

Old endpoint:

```text
GET /playlists/{playlist_id}/tracks
```

New endpoint:

```text
GET /playlists/{playlist_id}/items
```

## Dependency updates

The project also required dependency updates so the provider could compile with a modern Go toolchain.

Updated packages included:

```text
github.com/zmb3/spotify/v2
github.com/golang/protobuf
```

## Result

After rebuilding the provider and configuring Terraform to use the local development build, Terraform successfully created and managed a Spotify playlist.