#' Win rate by group
#'
#' Shows games played, games won, and win percentage for each group.
#'
#' @param log A pb_log object.
#' @param by Column to group by, such as "partner", "event_type", or "venue".
#' @return A data frame with one row per group.
#' @examples
#' log <- pb_log(pb_games, player = "Adriel")
#' win_rate(log, by = "partner")
#' win_rate(log, by = "event_type")
#' @export
win_rate <- function(log, by = "partner") {
  # check the input
  if (!inherits(log, "pb_log")) stop("log must be a pb_log object")
  games <- log$games
  if (!by %in% names(games)) stop("no column called ", by)

  # count games and wins for each group
  won <- games$my_score > games$opp_score
  played <- tapply(won, games[[by]], length)
  wins <- tapply(won, games[[by]], sum)

  # put it in a table
  result <- data.frame(group = names(played),
                       games = as.vector(played),
                       wins = as.vector(wins))
  result$win_pct <- round(result$wins / result$games * 100, 1)

  # most played first
  result <- result[order(result$games, decreasing = TRUE), ]
  rownames(result) <- NULL
  result
}
