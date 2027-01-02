---
name: 'Four ways to use the compact subspace test for transversal dichotomies'
kind: general
concerns:
  properties: [compact, r1, k1-hausdorff, hereditarily-lindelof, sigma-locally-finite-network, gdelta-space, compact-sets-countable, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.compact_network
---
## Statement

Suppose the compact subspaces of $X$
[cover convergence on countable sets](transversal-full-subspaces.md)
and $X$ is [$R_1$](../properties/r1.md) or
[$k_1$-Hausdorff](../properties/k1-hausdorff.md).
Each of the following conditions suffices for both the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies.

1. $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
2. $X$ has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
3. $X$ is a [$G_\delta$ space](../properties/gdelta-space.md).
4. [All compact subsets of $X$ are countable](../properties/compact-sets-countable.md).

## Proof

Let $K$ be a compact subspace. We show it is hereditarily Lindelöf.

* In the first case this is immediate.
* The restricted network is still $\sigma$-locally finite. Since
  $K$ is Lindelöf this yields a
  [countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md),
  giving
  [hereditary Lindelöfness](countable-network-implies-hereditarily-lindelof.md).
* Every closed set in $K$ is the trace of a closed set in $X$, so
  $K$ is a $G_\delta$ space. It is Lindelöf by compactness and
  hence [hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md).
* In the last case every subset of $K$ is countable, hence Lindelöf.

In both separation cases $K$ is $R_1$, since in the second it is
even Hausdorff. It has [pointwise countable type](../properties/pointwise-countable-type.md)
since $K$ itself is compact with the single outer neighbourhood $K$ in $K$.
Thus $K$ is [first countable](pointwise-countable-type-r1-hereditarily-lindelof-first-countable.md).
A countable local base is a $cs^*$-network, so we can use the
[network test on this family](transversal-subspace-networks.md). $\blacksquare$
