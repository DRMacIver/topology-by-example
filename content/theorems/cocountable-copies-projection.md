---
name: Projection of separable maps into cocountable copies
kind: general
concerns:
  operators: [cocountable-copies]
  properties: [separable]
status: lean
lean: TopologyByExample.CocountableCopies.read_cont
---
## Statement

Let $q:E(X)\to X$ forget the index of a point in the space of
[cocountable copies](../operators/cocountable-copies.md). If $Y$ is
[separable](../properties/separable.md) and $f:Y\to E(X)$ is continuous,
then $q\circ f$ is continuous.

## Proof

The outer copies are pairwise disjoint open sets. Their nonempty
preimages each meet a fixed countable dense set of $Y$, so only
countably many outer copies meet $f[Y]$. For an open set $U$ of $X$,
adjoin to $q^{-1}(U)$ all outer copies disjoint from $f[Y]$. The
resulting set is open in $E(X)$ and has the same preimage under $f$,
so $(q\circ f)^{-1}(U)$ is open. $\blacksquare$
