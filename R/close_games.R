#' Results in close games
#'
#' Splits games into close games (decided by a small margin) and
#' all other games, then shows your win rate in each.
#'
#' @param log A pb_log object.
#' @param margin The most points a game can be decided by to count as close.
#' @return A data frame with games, wins, and win percentage for close
#'   and not close games.
#' @examples
#' log <- pb_log(pb_games, player = "Adriel")
#' close_games(log)
#' close_games(log, margin = 3)
#' @export
close_games <- function(log, margin = 2) {
  # check the input
  if (!inherits(log, "pb_log")) stop("log must be a pb_log object")
  games <- log$games

  # how many points each game was decided by
  diff <- abs(games$my_score - games$opp_score)
  type <- ifelse(diff <= margin, "close", "not close")

  # count games and wins for each type
  won <- games$my_score > games$opp_score
  played <- tapply(won, type, length)
  wins <- tapply(won, type, sum)

  # put it in a table
  result <- data.frame(type = names(played),
                       games = as.vector(played),
                       wins = as.vector(wins))
  result$win_pct <- round(result$wins / result$games * 100, 1)
  result
}
