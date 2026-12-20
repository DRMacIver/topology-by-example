---
name: Compact sets are hereditarily compact
order: 11
status: lean
lean: TopologyByExample.LiftHull.compact_of_subset
---
## Statement

For the maximal family in the definition, every subset of a compact
set is compact.

## Proof

Let $S\subseteq K$ with $K$ compact. Then $S$ is [countable](compact-countable.md).
If an open cover of $S$ has no finite subcover, take a countable
subcover $U_0,U_1,\ldots$ and choose $x_n\in S\setminus\bigcup_{i\le n}U_i$.
No term is a cluster point, since any $U_i$ containing it is
eventually avoided. This contradicts the
[cluster point property for sequences in $K$](cluster-term.md).
$\blacksquare$
