---
value: false
status: lean
lean: TopologyByExample.MarkedSheets.MarkerTripleSum.not_countableHomeomorphismGroup
---
## Proof

Use the locally finite family of nonempty clopen subsets $S_k$ of $W$ from the [doubled tree](../marker-tree-sum-double/countable-homeomorphism-group.md). For clarity, $S_k$ consists of points whose coordinate at the $k$-th child of the root has first Erdős coordinate $1$. The value $1$ is isolated in the dyadic alphabet. A point belongs to at most one $S_k$, since a nonzero child coordinate determines the root attachment. To see local finiteness directly, fix $x\in W$. Outside finitely many children its coordinate norms are less than $1/2$, so the ball of radius $1/2$ about $x$ misses the corresponding $S_k$.

Each subunion of this family is clopen. On any such subunion assign the transposition $(0\ 1)$, using the identity elsewhere. The [sheet action](results/sheet-action.md) gives distinct homeomorphisms for distinct subsets of $\mathbb N$, an uncountable family. $\blacksquare$
