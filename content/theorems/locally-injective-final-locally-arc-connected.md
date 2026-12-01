---
name: Local arc connectedness for final topologies given by locally injective maps
kind: general
concerns: {properties: [t2, locally-arc-connected, arc-connected]}
status: lean
lean: TopologyByExample.locallyArcConnectedSpace_of_final
---
## Statement

Let a Hausdorff space $X$ have the final topology for a family of locally
injective continuous maps $f_i:Y_i\to X$ from
[locally arc connected](../properties/locally-arc-connected.md) spaces.
Then $X$ is locally arc connected.

## Proof

Fix $x$ in an open set $U$ of $X$. Let $C$ consist of $x$ and the points
joined to $x$ by an arc in $U$. In a Hausdorff space
[arcs can be joined](joining-arcs-in-hausdorff-spaces.md). Every point along an arc from $x$ is
joined to $x$ by its initial segment. Consequently any two distinct points of
$C$ can be joined by an arc in $C$.

If $f_i(y)\in C$, choose an arc connected open neighbourhood $V$ of $y$
inside $f_i^{-1}(U)$ on which $f_i$ is injective. Its points map to points
joined to $f_i(y)$ inside $U$, so $f_i(V)\subseteq C$. This proves that each
$f_i^{-1}(C)$ is open. By the final topology $C$ is open, giving the required
neighbourhood of $x$. $\blacksquare$
