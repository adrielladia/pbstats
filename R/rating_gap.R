#' Results against higher or lower rated teams
#'
#' Compares your team's average DUPR rating with the opponents' average
#' rating for each game, then shows your win rate in each group.
#'
#' @param log A pb_log object.
#' @param margin How close the ratings must be to count as "even".
#' @return A data frame with games, wins, and win percentage for each group.
#' @examples
#' log <- pb_log(pb_games, player = "Adriel")
#' rating_gap(log)
#' @export
rating_gap <- functdevtools::load_all()ion(log, margin = 0.1) {
  # check the input
  if (!inherits(log, "pb_log")) stop("log must be a pb_log object")
  games <- log$games

  # average rating for each team
  my_team <- (games$my_rating + games$partner_rating) / 2
  opp_team <- (games$opp1_rating + games$opp2_rating) / 2
  gap <- opp_team - my_team

  # label each game
  matchup <- ifelse(gap > margin, "opponents higher",
                    ifelse(gap < -margin, "opponents lower", "even"))

  # count games and wins for each label
  won <- games$my_score > games$opp_score
  played <- tapply(won, matchup, length)
  wins <- tapply(won, matchup, sum)

  # put it in a table
  result <- data.frame(matchup = names(played),
                       games = as.vector(played),
                       wins = as.vector(wins))
  result$win_pct <- round(result$wins / result$games * 100, 1)
  result
}
