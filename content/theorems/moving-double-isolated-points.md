---
name: Doubletons at isolated points and large fibres elsewhere
kind: general
concerns:
  properties: [artinian, t0, connected, finite, finitely-many-open-sets, second-countable,
    weight-at-most-c, locally-finite, locally-countable, has-isolated-point, has-closed-point,
    has-cut-point, locally-injectively-path-connected, collectionwise-hausdorff, van-douwen-d-space,
    pseudonormal, homeomorphism-fixed-point-property, abelian-homeomorphism-group,
    torsion-homeomorphism-group, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.Marks.small_isolated
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md) with a set of
[moving marks](infinite-moving-marked-indiscrete-fibres.md).
Suppose $X$ has an isolated point, no isolated point is marked
and some closed point is unmarked. For an infinite cardinal $\kappa$,
give marked points singleton fibres, isolated points doubleton fibres,
and all other points [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of size $\kappa$.

The resulting space $Y$ has Kolmogorov quotient $X$, size
$\max(|X|,\kappa)$ and the cardinal and local size bounds of the
[construction with exceptional fibres](infinite-marked-indiscrete-fibres.md).
Its homeomorphism group is nonabelian, contains an element of infinite
order and has nontrivial point stabilizers. A homeomorphism without
fixed points exists.

The space $Y$ has no isolated points and fails both
[local injective path connectedness](../properties/locally-injectively-path-connected.md)
and the [D-space property](../properties/van-douwen-d-space.md).
It has a closed point or a cut point exactly when $X$ has a marked
point of the corresponding kind. It is collectionwise Hausdorff
exactly when no two distinct marked closed points share a generisation.
It fails pseudonormality if two points with a common generisation
have disjoint closures, one countable and entirely marked.

## Proof

The unmarked closed point is not isolated, so its fibre has size
$\kappa$. This gives the size bounds and
[noncommuting permutations and an element of infinite order](indiscrete-fibres-infinite-actions.md).
The given motion preserves the three sets of sites and moves
every singleton fibre. Hence it [lifts without fixed points](indiscrete-fibres-fixed-points.md).
The same motion rules out [trivial point stabilizers](indiscrete-fibres-trivial-stabilizer.md).

Apply the [endpoint](indiscrete-fibres-closed-isolated.md),
[cut point](indiscrete-fibres-cut-point.md) and
[collectionwise Hausdorff](indiscrete-fibres-collectionwise-hausdorff.md)
tests. A doubleton over an isolated point obstructs
[local injective paths](indiscrete-fibres-local-injective-paths.md),
and the unmarked closed point has no marked closed specialisation,
preventing a [closed discrete kernel](indiscrete-fibres-closed-kernels.md).
The indicated countable closure still has countable inverse image,
so the [pseudonormality test](indiscrete-fibres-pseudonormal.md)
gives the final assertion. $\blacksquare$
