# pbstats

pbstats analyzes a pickleball player's game history from DUPR. DUPR gives you
one rating number. pbstats breaks down *why* you win or lose: who you win
with, how you do against higher- and lower-rated teams, and how you do in
close games.

## Installation

```r
# install.packages("devtools")
devtools::install_github("adrielladia/pbstats")
```

## Example

```r
library(pbstats)

log <- pb_log(pb_games, player = "Adriel")
log
#> Pickleball log for Adriel
#> Games: 64 | Matches: 40
#> Dates: 2026-09-16 to 2026-11-04
#> Games won: 39 (60.9%)

rating_gap(log)
#>            matchup games wins win_pct
#> 1             even    20   10    50.0
#> 2 opponents higher    12    2    16.7
#> 3  opponents lower    32   27    84.4

close_games(log)
#>        type games wins win_pct
#> 1     close     9    4    44.4
#> 2 not close    55   35    63.6

summary(log)
plot(log)
```

## What's in the package

| Function | What it does |
|---|---|
| `pb_log()` | Checks a data frame of games and turns it into a `pb_log` object |
| `win_rate()` | Win % by partner, event type, or venue |
| `rating_gap()` | Win % against teams rated higher, lower, or about even |
| `close_games()` | Win % in games decided by 2 points or less vs. all others |
| `summary()` | Short report: record, average margin, results by event type, best partner |
| `plot()` | DUPR rating over time, one point per match |

**Class:** `pb_log` is an S3 class (a list holding the games and the player's
name) with `print`, `summary`, and `plot` methods.

**Data:** `pb_games` has 64 doubles games (40 matches) from my own DUPR match
history, September to November 2026. Partner and opponent names are replaced
with codes (PL01, PL02, ...) for privacy. The raw CSV is in `inst/extdata/`
and the cleaning script is in `data-raw/`. See `?pb_games`.

## Design choices

- **One S3 class.** Every function takes a `pb_log` object, so the data is
  checked once in `pb_log()` and the other functions can trust it.
- **Base R only.** No dependencies, so the package installs fast and is easy
  to read.
- **Functions reuse each other.** `summary()` calls `win_rate()` instead of
  repeating the same counting code.
- **One row per game, not per match.** Many matches are best of 3, so games
  give more data points and show close-game results.

## Limitations

- 64 games from one player over about two months is a small sample. The
  results describe my games, not pickleball in general.
- Ratings come from DUPR match cards; DUPR does not say if they are before
  or after each match.
- The order of matches on the same day is estimated, since DUPR does not
  show match times.
- The "even" rating group uses a 0.1 margin, which is a judgment call. You
  can change it with `rating_gap(log, margin = ...)`.

## AI use statement

**Tools used:** Claude (Anthropic).

**What I used it for:**
- Pulling my DUPR match history into a CSV and replacing player names with codes.
- Step-by-step help with package setup (usethis, git, GitHub) and debugging errors.
- Drafting the function code

**What I did myself:**
- Chose the topic (my own pickleball games) and the questions to answer.
- Provided the data from my DUPR account.
- Ran, tested, and fixed every function, and ran `devtools::check()` until it
  passed with 0 errors.

