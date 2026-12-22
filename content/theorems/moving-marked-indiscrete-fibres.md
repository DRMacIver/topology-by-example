---
name: Preserving a fixed-point-free action on marked points
kind: general
concerns:
  properties: [finite, t0, at-least-four-points, has-isolated-point, has-closed-point,
    collectionwise-hausdorff, van-douwen-d-space, nontrivial-point-stabilizers, has-cut-point,
    abelian-homeomorphism-group, homeomorphism-fixed-point-property, pseudonormal,
    locally-injectively-path-connected]
status: lean
lean: TopologyByExample.MarkedFibres.Motion.realize
---
## Statement

Let $X$ be a finite [T₀ space](../properties/t0.md) with at least four
points. Mark a proper subset $P$ of its points. Suppose a nonidentity
homeomorphism preserves $P$ and moves every point of $P$. Assume also
the following two conditions.

* There is a nonclosed [isolated point](../properties/has-isolated-point.md).
  If any isolated point is marked, such a point can be chosen marked.
* Two distinct [closed points](../properties/has-closed-point.md)
  share a generisation. If any closed point is marked, such a pair
  can be chosen with at least one member marked.

Choose a cardinal $\kappa\ge 2$. When $\kappa=2$, suppose further
that the homeomorphisms preserving $P$ commute with each other and
fix each point outside $P$.

Then there is a non-T₀ space $Y$ with Kolmogorov quotient $X$ and at
least four points, finite if $\kappa$ is finite and of size $\kappa$
otherwise. It has a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md),
all its [point stabilizers are nontrivial](../properties/nontrivial-point-stabilizers.md),
and its homeomorphism group is [abelian](../properties/abelian-homeomorphism-group.md)
exactly when $\kappa=2$.

Its other properties are determined by the marked points.

* $Y$ has an isolated point, a closed point or a
  [cut point](../properties/has-cut-point.md) exactly when $X$
  has a marked point of the corresponding kind.
* $Y$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
  exactly when no two distinct marked closed points share a generisation.
* $Y$ is a [D-space](../properties/van-douwen-d-space.md) exactly when
  every closed point of $X$ is marked.
* $Y$ is [pseudonormal](../properties/pseudonormal.md) exactly when
  $\kappa$ is uncountable and no closed point is marked.
* $Y$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
  exactly when $\kappa\ge\mathfrak c$ and no isolated point is marked.

## Proof

Give $X$ [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of size one over $P$ and size $\kappa$ elsewhere. At least one large
fibre occurs, giving the size assertions. The symmetries preserving
fibre sizes are exactly those preserving $P$. The given motion
[lifts without fixed points](indiscrete-fibres-fixed-points.md),
since none of its fixed points has a singleton fibre. Its existence
also rules out [trivial stabilizers](indiscrete-fibres-trivial-stabilizer.md).
For doubletons the hypotheses give [commutativity](indiscrete-fibres-abelian.md).
Larger fibres already admit noncommuting permutations.

The [isolated and closed points](indiscrete-fibres-closed-isolated.md)
and [cut points](indiscrete-fibres-cut-point.md) survive exactly at
singleton fibres. The tests for
[collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md)
and [closed discrete kernels](indiscrete-fibres-closed-kernels.md)
give the next two assertions.

For pseudonormality, the two closed fibres with a common generisation
cannot be separated. If $\kappa$ is countable or any closed point is
marked, we can choose one of them countable. Otherwise every nonempty
closed set contains an uncountable fibre over a closed point.
Finally, the [local path test](indiscrete-fibres-local-injective-paths.md)
requires a fibre of size at least $\mathfrak c$ over every nonclosed
isolated point. The first assumption on the marking gives the stated
criterion. $\blacksquare$
