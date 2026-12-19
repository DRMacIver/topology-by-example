---
name: "Recognising Euler characteristic zero by an infinite cyclic fundamental group"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, path-connected, euler-characteristic-zero, abelian-fundamental-group], spaces: [circle]}
status: lean
lean: TopologyByExample.CurveRank.euler_iff_cyclic
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

For nonempty [path connected](../properties/path-connected.md) $X$
and $x\in X$, the following conditions are equivalent.

1. $X$ has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).
2. $\pi_1(X,x)$ is infinite cyclic.
3. $\pi_1(X,x)$ is nontrivial and [abelian](../properties/abelian-fundamental-group.md).
4. Exactly one subset of $X$ is the image of a continuous injection
   from the [circle](../spaces/circle/index.md).

## Proof

The [classification by circle images](curve-one-circle-cyclic.md)
gives the equivalence of the last three conditions. For the first,
use the [first Betti number criterion](curve-euler-first-betti.md).

Suppose the first Betti number is one. By the Hurewicz theorem in degree
one, $H_1(X;\mathbb Z)$ is the abelianisation of $\pi_1(X,x)$. If the
fundamental group were trivial, then $H_1(X;\mathbb Z)$ would vanish
and so would $H_1(X;\mathbb Q)$, by clearing denominators. Thus there
[exists a circle image](curve-no-circle-trivial-fundamental.md), and
[it is unique](curve-euler-unique-circle.md).

Conversely, an infinite cyclic fundamental group gives an infinite
cyclic $H_1(X;\mathbb Z)$. Its generator spans rational first homology
after changing coefficients, since some positive multiple of every
rational cycle is integral. Moreover, the circle image gives a nonzero
class in rational first homology in both the
[weak Hausdorff case](weak-hausdorff-circle-homology-injection.md)
and the [countable dispersion case](unique-limits-dispersion-circle-test.md).
Hence the first Betti number is one. $\blacksquare$
