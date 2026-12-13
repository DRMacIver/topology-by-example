---
name: Local connectedness passes from an Alexandroff duplicate to its space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.locally-connected, arg1.locally-connected]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.locallyConnectedSpace_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[locally connected](../properties/locally-connected.md), then $X$ is locally connected.

## Proof

Let $U$ be a neighbourhood of $x$ in $X$. Then $p^{-1}(U)$ is a neighbourhood of $i(x)$ in
$D(X)$, so it contains a connected neighbourhood $W$ of $i(x)$. The continuous image
$p[W] \subseteq U$ is connected and contains the neighbourhood $i^{-1}(W)$ of $x$, so
$p[W]$ is a connected neighbourhood of $x$ inside $U$. $\blacksquare$
