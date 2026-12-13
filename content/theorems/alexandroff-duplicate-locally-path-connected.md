---
name: Local path connectedness passes from an Alexandroff duplicate to its space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.locally-path-connected, arg1.locally-path-connected]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.locallyPathConnectedSpace_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[locally path connected](../properties/locally-path-connected.md), then $X$ is locally
path connected.

## Proof

Let $U$ be a neighbourhood of $x$ in $X$. Then $p^{-1}(U)$ is a neighbourhood of $i(x)$ in
$D(X)$, so it contains a path-connected neighbourhood $W$ of $i(x)$. The continuous image
$p[W] \subseteq U$ is path connected and contains the neighbourhood $i^{-1}(W)$ of $x$,
so $p[W]$ is a path-connected neighbourhood of $x$ inside $U$. $\blacksquare$
