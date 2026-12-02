---
name: Compact subsets are countable
status: lean
lean: TopologyByExample.GenericLuzinSpace.compact_countable
---
## Statement

Every compact subset of $H$ is countable.

## Proof

Suppose $K\subseteq H$ were compact and uncountable. Remove the rational
points. The remaining set $K\setminus\mathbb Q$ is uncountable and is a
$G_\delta$ subset of the Polish space $K$, hence is Polish. It contains a
compact copy $C$ of the Cantor space: remove its countable open part and
choose disjoint nested balls of decreasing diameter in the remaining
perfect set, using completeness to take their branch limits.

The set $C$ is compact in $\mathbb R$ and misses the dense set
$\mathbb Q$. It therefore has empty interior and is nowhere dense. Its
uncountability contradicts the [Luzin property](construction.md).
$\blacksquare$
