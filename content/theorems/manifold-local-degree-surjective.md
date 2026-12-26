---
name: Surjectivity of a map of manifolds from a single open set
kind: general
concerns: {properties: [topological-manifold, connected, compact]}
status: lean
lean: TopologyByExample.HomeomorphicOver.onto
---
## Statement

Suppose $X,Y$ are nonempty connected Hausdorff spaces locally
homeomorphic to $\mathbb R^d$ with $d\ge 2$, and suppose $X$ is
compact. Let $p:X\to Y$ be continuous. If $p^{-1}(U)\to U$ is a
homeomorphism over some nonempty open $U\subseteq Y$, then $p$
is surjective.

## Proof

Work over $\mathbb F_2$. The [top class](manifold-mod-two-top-line.md)
of $X$ has [nonzero image](manifold-local-degree-injective.md) under
$p_*$. If $p$ missed $y\in Y$ this image would factor through the
[zero top homology of the punctured target](manifold-punctured-top.md),
a contradiction. $\blacksquare$
