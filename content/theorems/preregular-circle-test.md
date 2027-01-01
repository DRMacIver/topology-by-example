---
name: 'The circle criteria for preregular spaces'
kind: general
concerns:
  properties: [r1, dim-at-most-one, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.CurveRank.r1_reduction
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space of
[dimension at most one](../properties/dim-at-most-one.md)
or a preregular space admitting a [countable dispersion set](../properties/has-countable-dispersion-set.md).
After a possible refinement of the topology preserving convergent
sequences and their limits, $X$ admits a homotopy equivalence to
a space $Y$ satisfying one of the following conditions. Its fibres
are closed in the original topology.

* $Y$ is [weak Hausdorff](../properties/weak-hausdorff.md) of [dimension at most one](../properties/dim-at-most-one.md).
* $Y$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Use the original topology. The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of a preregular space is Hausdorff. The projection is a
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md)
with closed fibres. The quotient inherits the
[dimension bound](kolmogorov-quotient-dim-at-most-one.md)
or a [countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md),
respectively. A Hausdorff space is weak Hausdorff and has unique
sequential limits. $\blacksquare$
