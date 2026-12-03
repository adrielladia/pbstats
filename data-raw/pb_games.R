games <- read.csv("inst/extdata/games.csv")

games$event[games$event == "Wednesday Night Ladder Leaguero"] <- "Wednesday Night Ladder League"

games$date <- as.Date(games$date)

pb_games <- games
usethis::use_data(pb_games, overwrite = TRUE)


