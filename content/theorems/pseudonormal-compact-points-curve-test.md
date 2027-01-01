---
name: 'A homotopy equivalence for pseudonormal spaces with compact point closures'
kind: general
concerns:
  properties: [compact-point-closures, pseudonormal, dim-at-most-one, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.CompactPointClosures.rank_pseudo
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md) with [compact point closures](../properties/compact-point-closures.md).
Suppose each class of topologically indistinguishable points is
countable. Assume also that $X$ has either [dimension at most one](../properties/dim-at-most-one.md)
or a [countable dispersion set](../properties/has-countable-dispersion-set.md).

After a possible refinement of the topology preserving convergent
sequences and their limits, $X$ admits a homotopy equivalence to a
space $Y$ satisfying one of the following conditions. The fibres
are closed in the original topology.

* $Y$ is [weak Hausdorff](../properties/weak-hausdorff.md) of [dimension at most one](../properties/dim-at-most-one.md).
* $Y$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Use the original topology. The projection to the Kolmogorov quotient is a
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
Compose it with the [retraction onto the closed points](pseudonormal-countable-classes-retraction.md)
of that quotient. This is another homotopy equivalence and its target
$Y$ is Hausdorff, so the composite has closed fibres.

The quotient is homeomorphic to a retract of $X$ by choosing one
point in each class. Hence $Y$ inherits the
[dimension bound](retract-covering-dimension.md) when it holds.
Alternatively, a countable dispersion set
[passes to the quotient](kolmogorov-quotient-has-countable-dispersion-set.md)
and intersects $Y$ in a countable dispersion set. $\blacksquare$
