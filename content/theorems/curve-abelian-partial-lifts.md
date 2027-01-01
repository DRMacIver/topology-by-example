---
name: 'Partial lifts for abelian fundamental groups under the circle criteria'
kind: general
concerns:
  properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, abelian-fundamental-group, partial-lifts]
status: lean
lean: TopologyByExample.CurveRank.Reduction.lifts_of_abelian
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

If $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md),
then they admit [partial lifts](../properties/partial-lifts.md).

## Proof

The fundamental groups agree under the
[change of topology](sequential-equivalence-homotopy-groups.md)
and the homotopy equivalence, allowing a change of basepoint along
a path. In $Y$ every nontrivial abelian fundamental group is
[infinite cyclic](curve-one-circle-cyclic.md). Both the trivial group
and the infinite cyclic group are free, so they have
[partial lifts](partial-lifts-locally-free.md). $\blacksquare$
