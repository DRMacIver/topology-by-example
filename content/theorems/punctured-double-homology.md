---
name: Singular homology splits off in a punctured double
kind: general
status: lean
lean: TopologyByExample.PuncturedDouble.homology_leftInverse
---
## Statement

Let $p$ be a point of a compact first countable Hausdorff space $X$.
For every commutative ring $R$ and every $n\ge 0$, the map on
[singular homology](../glossary/singular-homology.md) induced by the
first copy of $X$ in the [punctured double](punctured-double-projection.md)
$$
i_*\colon H_n(X;R)\longrightarrow H_n(D_pX;R)
$$
has a left inverse induced by the coordinate projection on singular simplices.

## Proof

The topology of the double makes $i$ continuous. Each standard simplex
is first countable and locally connected, so the
[projection theorem](punctured-double-projection.md) gives a singular
simplex $r\sigma$ in $X$ for every singular simplex $\sigma$ in $D_pX$.
Postcomposition by $r$ commutes with the face maps. Extending linearly
therefore gives a chain map. Since $ri$ is the identity, this chain map
is a left inverse on the chains of $X$. Passing to homology gives the
required splitting. $\blacksquare$
