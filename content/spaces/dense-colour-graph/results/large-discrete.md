---
name: Large closed discrete sets inside every nonempty open set
status: lean
lean: TopologyByExample.ColourGraph.large_discrete
order: 120
---
## Statement

Every nonempty open set $U$ contains a subset of cardinality
$\mathfrak c$ which is closed and discrete in the whole graph.

## Proof

Choose countably infinitely many [free tests](free-tests.md) outside the
exceptional family for $U$. Their combined answer partitions the
graph into $\mathfrak c$ clopen sets all meeting $U$. Each part
is open since it is pulled back from a countable intersection of
open sets on the horizontal P-space.

Choose one point of $U$ in each part. On each member of this
open partition the chosen set is a closed singleton. It follows
that the whole set is closed and discrete. $\blacksquare$
