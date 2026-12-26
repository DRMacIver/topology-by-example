---
name: 'Point-finite open expansions of compact covers'
kind: general
status: lean
lean: TopologyByExample.ColumnSequences.metacompact_of_compact_cover
---
## Statement

Let $X$ have a cover by compact sets $(K_j)_{j\in J}$. Suppose there
are open sets $W_j\supseteq K_j$ such that each point belongs to
only finitely many $W_j$. Then $X$ is
[metacompact](../properties/metacompact.md).

## Proof

Fix any open cover. For each $j$ choose a finite subfamily covering
$K_j$ and intersect its members with $W_j$. The resulting open sets
still cover $K_j$. Together they refine the given cover and cover
$X$. Each point lies in sets coming from only finitely many indices,
each contributing finitely many sets. $\blacksquare$
