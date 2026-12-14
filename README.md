# wcta-dashboard
WCTA CyberPatriot Dashboard — dashboard.wctacyber.org (Cloudflare Pages + D1)

## Tabs
- **WCTA Overview**: West CTA only. Registers, sortable leaderboard, category radar, tier ring + national percentile strip, team trajectory, season × round heatmap.
- **All Sites**: every school combined. Combined leaderboard, site comparison, image vs packet split, radar by school, school trend, school × round heatmap.
- **Schools**: one sub-tab per school, compared head to head with West CTA.
- **Scoreboard**: every row, sortable, with school/tier/round filters and CSV export. The **R1 + R2 Combined** round option adds both rounds, ranks every tracked team (NV Rank), and shows the official combined national rank when entered or a `~` estimate (average of R1 and R2 national percentiles).
- **Data Entry**: quick-entry grid (season → round → school). Saves on blur. Enter moves down a column.
- **Sites & Teams**: add schools, add team numbers per season, move teams between schools, rename, remove.
- **Coach's Insights** (replaced Analytics): weak-spot heatmap (team × category as % of best), points lost to penalties, tier bubble watch with cut-line history, and the postseason funnel with State → Semis advancement by tier.
- **Image labels**: from the 2026-27 State Round on, the three image columns read Debian / Mint / Server (stored in the `linux` / `win_desktop` / `win_server` columns).
- **Semi-Finals**: same as before, filterable by school.

## Files
- `index.html`: the whole front end (no build step)
- `functions/api/data.js`: `GET /api/data` returns seasons, sites, and the team registry
- `functions/api/entry.js`: `POST` saves scores (partial update), round info, or clears a row
- `functions/api/sites.js`: `POST` adds, renames, recolors, or deletes a school
- `functions/api/teams.js`: `POST` adds, moves, renames, or removes a team
- `schema.sql`: **fresh install only** (it drops tables)
- `migrations/003_state_26-27.sql`: 2026-27 State Round scores for West CTA, the official R1 + R2 combined national ranks, and three R1/R2 fixes. Run once (safe to re-run).
- `migrations/002_cumulative_rank.sql`: adds the `cum_natl_rank` column (official R1 + R2 combined national rank, entered on the R2 row). Run once.
- `migrations/001_multi_school.sql`: adds `sites` + `teams` tables and seeds 26-27 R1 and the 25-26 other-school packet scores. Non-destructive and safe to re-run.

All POST routes require the `X-Admin-Key` header, which must match the `ADMIN_KEY` environment variable.

## Upgrading the live database
Run `migrations/001_multi_school.sql`, then `migrations/002_cumulative_rank.sql`, then `migrations/003_state_26-27.sql` once each in Cloudflare → D1 → your database → Console.
Do **not** run `schema.sql` on the live database.
