---
name: Compact subsets have empty interior
status: lean
lean: TopologyByExample.IrrationalCoordinatePlane.interior_compact_eq_empty
---
## Statement

Every compact subset of $X$ has empty interior in $X$.

## Proof

Let $K$ be compact. Its image in the Euclidean plane is compact and therefore
closed. Suppose that a nonempty relatively open set $U\cap X$, with $U$ open
in the plane, lies in $K$. Since $X$ is dense in the plane, $U$ lies in the
closure of $U\cap X$, hence in $K$. But $\mathbb Q^2$ is also dense in the plane,
so $U$ contains a rational pair. This contradicts $K\subseteq X$. $\blacksquare$
