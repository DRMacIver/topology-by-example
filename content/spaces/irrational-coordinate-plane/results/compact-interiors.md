---
name: Compact subsets have empty interior
status: lean
lean: TopologyByExample.IrrationalCoordinatePlane.interior_compact_eq_empty
---
## Statement

Every compact subset of $X$ has empty interior in $X$.

## Proof

Let $K \subseteq X$ be compact. Then $K$ is compact in the Hausdorff Euclidean plane $\mathbb{R}^2$ and is therefore closed in $\mathbb{R}^2$. Suppose for contradiction that $K$ contains a nonempty subset $U \cap X$ open in $X$, where $U \subseteq \mathbb{R}^2$ is open in the Euclidean plane. Because $X$ is dense in $\mathbb{R}^2$, every point of $U$ lies in the Euclidean closure of $U \cap X$, so $U \subseteq K$. Since $\mathbb{Q}^2$ is also dense in $\mathbb{R}^2$, the nonempty open set $U$ contains a point of $\mathbb{Q}^2$, contradicting $K \subseteq X$. $\blacksquare$
