---
name: 'Countable neighbourhoods and bands'
order: 18
status: lean
lean: TopologyByExample.ColumnSequences.Data.locallyCountable_iff
---
## Statement

Every point has a countable neighbourhood if and only if for every
$n$ some band $B_n(K_n,k)$ is countable.

## Proof

*Sufficiency.* These bands give countable neighbourhoods at the
column points. Each remaining point has a countable neighbourhood
$T_i(0)$.

*Necessity.* In a fixed [countable column](columns.md) the union of
one countable open neighbourhood per point is countable. By the
[compact selection argument](compact-selection.md), that union
contains a band over the whole column. $\blacksquare$
