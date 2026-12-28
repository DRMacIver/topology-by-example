---
name: An isomorphism on top homology from a single open set
kind: general
concerns: {properties: [topological-manifold, connected, rationally-acyclic]}
status: lean
lean: TopologyByExample.HomeomorphicOver.manifold_bijective
---
## Statement

Suppose $X,Y$ are nonempty connected Hausdorff spaces locally
homeomorphic to $\mathbb R^d$ with $d\ge 2$. Let $p:X\to Y$ be
continuous and suppose $p^{-1}(U)\to U$ is a homeomorphism over
some nonempty open set $U\subseteq Y$. If $F$ is a field and
$H_d(X;F)\ne0$, then $p_*:H_d(X;F)\to H_d(Y;F)$ is an isomorphism.

## Proof

The [injection on top homology](manifold-local-degree-injective.md)
has nonzero image. The target has
[dimension at most one](manifold-top-line-injection.md), so the
map is surjective as well. $\blacksquare$
