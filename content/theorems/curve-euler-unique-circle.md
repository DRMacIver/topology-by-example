---
name: "Euler characteristic zero allows at most one circle image"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, path-connected, euler-characteristic-zero], spaces: [circle]}
status: lean
lean: TopologyByExample.CurveRank.equal_of_euler
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $X$ is [path connected](../properties/path-connected.md) with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
any two continuous injections from the [circle](../spaces/circle/index.md)
into $X$ have the same image.

## Proof

The existence of the two maps ensures nonemptiness. Hence the
[first Betti number is one](curve-euler-first-betti.md).
If the images differ, order them so that the first contains a point
off the second. Mark this point on the first image and any point
on the second. The [bound for marked circles](curve-marked-circles-homology.md)
over $\mathbb Q$ gives first Betti number at least two, a contradiction. $\blacksquare$
