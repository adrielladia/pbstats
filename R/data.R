#' Pickleball games from DUPR
#'
#' 64 doubles games (40 matches) from my DUPR match history,
#' September to November 2026. Partner and opponent names are
#' replaced with codes.
#'
#' @format A data frame with 64 rows and 19 columns:
#' \describe{
#'   \item{match_id}{Match number, oldest to newest}
#'   \item{game}{Game number within the match}
#'   \item{date}{Date of the match}
#'   \item{event}{Event name}
#'   \item{event_type}{"league" or "tournament"}
#'   \item{venue}{Where the match was played}
#'   \item{partner}{Partner code}
#'   \item{opp1}{First opponent code}
#'   \item{opp2}{Second opponent code}
#'   \item{my_rating}{My DUPR rating shown on the match}
#'   \item{partner_rating}{Partner DUPR rating}
#'   \item{opp1_rating}{First opponent DUPR rating}
#'   \item{opp2_rating}{Second opponent DUPR rating}
#'   \item{my_score}{My team's points}
#'   \item{opp_score}{Opponent team's points}
#'   \item{game_to}{Points needed to win the game (11 or 15)}
#'   \item{game_result}{"W" or "L" for the game}
#'   \item{match_result}{"W" or "L" for the match}
#'   \item{rating_change}{Change in my DUPR rating after the match}
#' }
#' @source My DUPR match history (dupr.com), collected November 2026.
"pb_games"
