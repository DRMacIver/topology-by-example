---
property: weakly-locally-compact
when: [finite-levels]
value: true
status: lean
lean: TopologyByExample.ColumnSequences.Data.weaklyLocallyCompact_iff
lean_proof: '(TopologyByExample.ColumnSequences.Data.weaklyLocallyCompact_iff A).mpr h_finite_levels'
---
Bands with sufficiently high cutoffs in each column are
[compact neighbourhoods](../results/compact-neighbourhoods.md).
Elsewhere use the [compact tails](../results/sequences.md) $T_i(0)$. $\blacksquare$
