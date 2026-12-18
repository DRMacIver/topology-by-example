---
name: "When a path component has trivial fundamental group"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, finite-fundamental-group], spaces: [circle]}
status: lean
lean: TopologyByExample.CurveRank.trivial_iff
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

For $x\in X$ the following are equivalent.

1. $\pi_1(X,x)$ is [finite](../properties/finite-fundamental-group.md).
2. $\pi_1(X,x)$ is trivial.
3. The path component of $x$ contains no image of a continuous
   injection from the [circle](../spaces/circle/index.md).

## Proof

A continuous injection from the circle
[induces an injection](curve-circle-fundamental-injection.md) on
fundamental groups. The [fundamental group of the circle](../spaces/circle/finite-fundamental-group.md)
is infinite cyclic. Change of basepoint along a path therefore shows
that the first condition implies the third.

Assume the third condition. Given a loop at $x$, factor it through
a [compact Hausdorff space](curve-compact-factor.md) mapping continuously
and injectively to $X$. The lifted path is a loop by injectivity. Its
image is path connected and contains no circle, since a circle there
would give a continuous injection into the path component of $x$.
This image is [weakly contractible](no-circle-weak-contraction.md).
Thus the lifted loop contracts relative to its endpoints. Composing
with the map to $X$ contracts the original loop. Finally, every trivial
group is finite. $\blacksquare$
