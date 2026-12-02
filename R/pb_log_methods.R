#' Summarize a pickleball game log
#'
#' Prints a short report: overall record, average point margin,
#' results by event type, and the partner with the best win rate.
#'
#' @param object A pb_log object.
#' @param ... Not used.
#' @return A list with the numbers in the report, invisibly.
#' @examples
#' log <- pb_log(pb_games, player = "Adriel")
#' summary(log)
#' @export
summary.pb_log <- function(object, ...) {
  games <- object$games
  won <- games$my_score > games$opp_score

  # overall record and average margin
  wins <- sum(won)
  losses <- sum(!won)
  margin <- round(mean(games$my_score - games$opp_score), 1)

  # results by event type
  events <- win_rate(object, by = "event_type")

  # best partner with at least 5 games together
  partners <- win_rate(object, by = "partner")
  partners <- partners[partners$games >= 5, ]
  best <- partners[which.max(partners$win_pct), ]

  # print the report
  cat("Summary for", object$player, "\n")
  cat("Record:", wins, "-", losses, "\n")
  cat("Average point margin:", margin, "\n\n")
  cat("By event type:\n")
  print(events)
  cat("\nBest partner (5+ games):", best$group, "-",
      paste0(best$win_pct, "%"), "in", best$games, "games\n")

  invisible(list(wins = wins, losses = losses, margin = margin,
                 events = events, best_partner = best))
}

#' Plot a pickleball game log
#'
#' Plots your DUPR rating over time, one point per match.
#'
#' @param x A pb_log object.
#' @param ... Other arguments passed to plot().
#' @return x, invisibly.
#' @examples
#' log <- pb_log(pb_games, player = "Adriel")
#' plot(log)
#' @export
plot.pb_log <- function(x, ...) {
  games <- x$games

  # keep one row per match
  matches <- games[!duplicated(games$match_id), ]

  plot(matches$match_id, matches$my_rating, type = "b",
       xlab = "Match number", ylab = "DUPR rating",
       main = paste("DUPR rating over time:", x$player), ...)
  invisible(x)
}
