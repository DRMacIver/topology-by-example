# Study acceleration audit, 2 December 2026

Read-only diagnosis requested during the paused goal review. No workers resumed,
no proof was changed, and no full test/build/certificate gate was repeated.
Evidence: batch-5 study inventory and verification; batch-9 exact projection;
current witness-search and frontier implementations; current canonical
reevaluation of historical one-gap recipes (2.929 seconds).

## Findings

The study has 28 exact true/false coordinates. One complete witness settles one
full row and all compatible partial queries, not other full rows obtained by
flipping coordinates. Further full rows require actual constructions and proved
transfer rules. Existing six generic operators are sum, product, countable power,
open extension, closed extension and one-point compactification.

Construction propagation already increases 114 named patterns to 418 witnessed
patterns. The last certified refresh evaluated 70,455 expressions, retained
8,764 witnesses and used 35 saved recipes. It was depth one plus saved deeper
recipes, uncapped but explicitly not a fixed point. A previously recorded deeper
heuristic search hit its cap. There is no evidence that existing operators have
exhausted their yield.

The heuristic in tools/study_witness_search.py retains one representative per
projected partial study signature and condition set. Its own documentation
correctly warns that discarded representatives may have useful properties outside
the study. The general frontier closure instead uses all property/condition
information and monotone dominance. Preserve construction-relevant information
when improving the study search; projection alone is not a sound exhaustion test.

The historical 659 unwitnessed candidates include 575 connected, 450 non-Hausdorff
and only three metrizable rows. Categories overlap. This describes the candidate
theory, not mathematical satisfiability. Sums of two nonempty spaces cannot create
connected examples. Consequently the strongest simple closure operation for
some earlier studies is less useful in this remaining region.

Historical incomplete canonical constructions include 1,200 recipes missing just
one study property: 630 countable metacompactness, 197 normality, 146 arc
connectedness, 116 complete normality, 91 local arc connectedness, 16
biconnectedness, two zero dimensionality and two connectedness. Recipe counts
are not distinct-row counts. Current canonical reevaluation of those recipes
found no newly completed previously unwitnessed patterns. The distinct old
unwitnessed patterns compatible with current one-gap recipes are:

| Missing property | Compatible candidate patterns |
| --- | ---: |
| Arc connectedness | 34 |
| Countable metacompactness | 18 |
| Biconnectedness | 9 |
| Normality | 9 |
| Complete normality | 7 |

These sets overlap and their sizes are opportunity bounds, not predicted gains.
For example, open extensions of the Alexandroff square and altered long ray
have arc-connectedness gaps; countable power of the Kirch space has a countable
metacompactness gap. Reuse or derive exact transfer statements before designing
new named spaces. Detailed scratch results: work/study-stocktake/one-gap-audit.json.

The 95 minimal unresolved triples are useful clusters. Regular + not completely
regular + locally connected occurs in 70 of the unwitnessed candidates;
not locally connected + biconnected + no dispersion point occurs in 63.
Neither is asserted impossible. A theorem excluding a cluster could eliminate
all its candidates; a witness for the triple alone does not realize every full
row extending it. Research both sides and measure construction closure of any
new witness. Source-assisted and canonical complete candidate counts agree at
1,077 in the saved inventory: importing the existing source theorem list alone
will not close this gap.

## Owner corrections and prioritization

Book completion is first, study completion second, literature imports third,
primarily for their contribution to the study. The sum observation above does
not justify neglecting connectification: notes/backlog.md explicitly records
bridged sums and the separated-spine hedgehog with uniform base neighbourhoods.
The earlier connectedness study, research.md section3.4, checked bridged sums
for its smaller property set and deferred them because products sufficed there.
That historical deferral is not a reason to omit them from this merged study.
General UniformCone theory and path-connectedness already exist, although the
cone is not registered as an operator. Its positive part has the product topology,
so it must not be conflated with the proposed separated-spine hedgehog. Closed
extension is already a search operator, with incomplete transfer coverage.

Use the owner's homogenising strategy to close small residual strata and narrow
the class needing further theory. The three historical metric candidates are:

- Biconnected, no dispersion point, totally path disconnected, not completely
  metrizable.
- The same study signature but completely metrizable.
- Arc connected and locally connected, not locally path connected, not completely
  metrizable (all remaining coordinates are fixed in the actual full row).

Miller's conditional construction is relevant to the first kind of signature;
no unconditional realization follows from a CH construction. Research both
witnesses and obstructions for each exact row; do not presume all three exist.
Other small positive strata are zero-dimensional5, totally separated14, perfectly
normal19 and totally disconnected28. These overlap; counts are candidate counts,
not established existence or independence claims. Fully resolved strata should
leave the active search while remaining covered by the full classification.

## Recommended next study parcel

1. Refresh and retain full construction states incrementally. Seed new work
   with prior recipes; evaluate new states against old ones. Report gains per
   expansion round, retained states, caps and exact stopping conditions.
2. Audit missing transfer rules, ranked by distinct candidate patterns reachable
   rather than number of duplicate recipes. Prioritize arc connectedness of
   extensions and covering/separation properties of the actual relevant products.
3. Rank minimal unresolved combinations by candidate coverage and existing
   partial witnesses. For each cluster, research a general obstruction and a
   construction in parallel conceptually; assign exclusive implementation owners.
4. Reserve substantial worker capacity for this study. A candidate construction
   gets a forecast of its new patterns after operator closure, not just a claim
   that it is an interesting literature example. Keep the separate book and
   literature obligations visible, but do not use their progress as a proxy for
   study progress.
5. Report newly witnessed rows, excluded candidates, researched unresolved cases,
   conditional outcomes and actual publication separately. Batch expensive Lean
   certificates after mathematical gains; search experiments need no full rebuild.

No claim is made that most remaining candidates are satisfiable or that the
listed opportunities will all yield new witnesses. The evidence does establish
that search depth, transfer-rule coverage and prioritization remain actionable
before concluding the remaining mathematics is intrinsically slow.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
