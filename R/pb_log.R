#' Create a pickleball game log
#'
#' Turns a data frame of games into a pb_log object.
#'
#' @param games A data frame of games, like pb_games.
#' @param player Name of the player.
#' @return An object of class "pb_log".
#' @examples
#' log <- pb_log(pb_games, player = "Adriel")
#' log
#' @export
pb_log <- function(games, player = "Me") {
  # check the needed columns are there
  needed <- c("match_id", "date", "partner", "my_score", "opp_score",
              "my_rating", "partner_rating", "opp1_rating", "opp2_rating")
  missing <- needed[!needed %in% names(games)]
  if (length(missing) > 0) {
    stop("missing columns: ", paste(missing, collapse = ", "))
  }

  # check scores are not negative
  if (any(games$my_score < 0) || any(games$opp_score < 0)) {
    stop("scores can't be negative")
  }

  # build the object
  log <- list(games = games, player = player)
  class(log) <- "pb_log"
  log
}

#' Print a pickleball game log
#'
#' @param x A pb_log object.
#' @param ... Not used.
#' @return x, invisibly.
#' @examples
#' log <- pb_log(pb_games, player = "Adriel")
#' print(log)
#' @export
print.pb_log <- function(x, ...) {
  games <- x$games
  wins <- sum(games$my_score > games$opp_score)
  pct <- round(wins / nrow(games) * 100, 1)

  cat("Pickleball log for", x$player, "\n")
  cat("Games:", nrow(games), "| Matches:", length(unique(games$match_id)), "\n")
  cat("Dates:", format(min(games$date)), "to", format(max(games$date)), "\n")
  cat("Games won:", wins, paste0("(", pct, "%)"), "\n")
  invisible(x)
}
