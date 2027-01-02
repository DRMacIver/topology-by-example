---
name: 'Free fundamental groups from finite generation of first homology on curves'
kind: general
concerns:
  properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, local-path-homotopy, partial-lifts]
status: lean
lean: TopologyByExample.CurveRank.Reduction.free
---
## Statement

Suppose a finer topology on $X$, possibly the same topology, has
exactly the same convergent sequences with the same limits. Denote this
space by $Z$. Let $r:Z\to Y$ be a
[homotopy equivalence](../glossary/homotopy-and-retract.md) whose
fibres are closed in $X$, and suppose one of the following holds.

* $Y$ is [weak Hausdorff](../properties/weak-hausdorff.md) of [dimension at most one](../properties/dim-at-most-one.md).
* $Y$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $H_1(X;R)$ is finitely generated over some nonzero commutative
ring $R$, all the fundamental groups of $X$ are free.

## Proof

The [two open sets](curve-two-parallel-open-sets.md) give a
[homomorphic section](order-two-parallel-paths-section.md) from
each fundamental group into a free group. A section is injective,
so the Nielsen–Schreier theorem applies. $\blacksquare$
