# First full-study construction-query run

The owner asked whether the new tool closes any remaining rows, then whether a
zero yield indicates unavailable constructions or a tool bug. This is a bounded
search and differential audit, not a new classification certificate.

## Search result

All 659 unwitnessed candidates from the last certified 418/1,077 inventory were
queried against current canonical theory. No new refutations were found. Seeds
included current canonical spaces, a representative for every previously
witnessed row, the saved deeper recipes and the historical partial constructions.
They reduced to 3,104 distinct full-information seed states.

Four budgeted expansion passes performed 421,967 transitions and retained 49,010
states. They found zero new complete study patterns. The 418 historical witnessed
patterns were all retained. Each pass took approximately 35 seconds of expansion;
initialization, saved-recipe evaluation, cache replay and diagnostics are extra.
The search did not reach a fixed point. No Lean build or certificate compilation
was needed because no new witness/refutation was claimed.

## Correctness versus scheduling

A separate fixed-seed audit replayed 249 sampled saved states through the ordinary
canonical evaluator and compared 1,000 sampled operator transitions against the
compiled evaluator. There were no mismatches or contradictions. It also recovered
all 418 historical patterns. This supports correctness but is not a proof that
no implementation bug exists, nor an exhaustive check of the full state space.

The agenda exposed a substantial performance limitation: only 458 of the 3,104
seed pivots had been fully processed, and none of the 45,906 generated states had
yet become a pivot. Some seed recipes were already composite, so this was not
literally confined to named-space pairs, but newly discovered states were not
being fed back into construction search within the budget.

A full bit-state dominance audit found 39,528 of the 49,010 retained states
subsumed by other retained states, leaving 9,482 undominated states (6.85 seconds).
The first implementation prunes only exact equality. Under its fixed Lean-only,
monotone transfer calculus, full-state dominance is the relevant next optimization;
query-projection equality is not. Keep inexpensive recipe representatives for
reporting, while eliminating dominated states from the expansion agenda.

Recommended next tool improvement: combine sound full-state dominance with fair
interleaving of new states and prior states, preserving explicit coverage tracking
for exhaustion. Differentially test that this changes scheduling/pruning, not the
reachable abstract closure. Then rerun the same query set and compare yields.
Do not interpret the present zero yield as evidence that no further rows are
accessible to the recorded constructions. Missing transfer rules and missing
registered operators remain additional possible bottlenecks.

## Diagnostics

The cache has 3,525 distinct partial study signatures. Distinct old unwitnessed
patterns compatible with a one-gap recipe now include arc connectedness37,
countable metacompactness19, biconnectedness19, normality14, complete normality10
and T1 two. These overlap and are opportunities, not established realizations.
The three metric candidates remain unanswered. The closest compatible recipes
for the two biconnected cases are countable powers of the Knaster–Kuratowski fan
and the complete Erdős dispersion space, respectively; both still lack the
biconnected/no-dispersion-point facts. These are not asserted true of those powers.

Raw recipes, fingerprints, resumable state, reports and audit scripts are retained
under ignored work/study-stocktake/all-rows/. The broader goal remains paused.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
