data "spotify_search_track" "songs" {
  artist = "Dolly Parton"
}

resource "spotify_playlist" "terraform_playlist" {
  name        = "Terraform Playlist Demo"
  description = "This playlist was created using Terraform"
  public      = true

  tracks = [
    data.spotify_search_track.songs.tracks[0].id,
    data.spotify_search_track.songs.tracks[1].id,
    data.spotify_search_track.songs.tracks[2].id
  ]
}