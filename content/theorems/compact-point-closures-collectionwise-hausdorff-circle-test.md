---
name: 'The circle criteria for collectionwise Hausdorff T₀ spaces with compact point closures'
kind: general
concerns:
  properties: [compact-point-closures, collectionwise-hausdorff, t0, dim-at-most-one, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.CompactPointClosures.rank_cwh
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) [$T_0$](../properties/t0.md)
space with [compact point closures](../properties/compact-point-closures.md).
If $X$ has [dimension at most one](../properties/dim-at-most-one.md)
or a [countable dispersion set](../properties/has-countable-dispersion-set.md),
one can refine its topology, preserving convergent sequences and all
their limits, so that the resulting space is homotopy equivalent to a
space $Y$ satisfying one of the following conditions. The fibres of the
equivalence are closed in the original topology.

* $Y$ is [weak Hausdorff](../properties/weak-hausdorff.md) of [dimension at most one](../properties/dim-at-most-one.md).
* $Y$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Each point [specialises to a closed point](compact-point-closures-closed-specialisations.md).
If $D$ is a countable closed discrete set and $p$ a closed point
outside $D$, then $D\cup\{p\}$ is closed and discrete. Expand its
points to pairwise disjoint open sets. The open set about $p$ and
the union of the others separate $p$ and $D$. The
[graph of closed specialisation](closed-specialisations-graph.md)
therefore gives the required refinement and homotopy equivalence. $\blacksquare$
