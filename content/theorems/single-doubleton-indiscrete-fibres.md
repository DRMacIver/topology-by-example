---
name: A single doubled point over an infinite rigid Artinian space
kind: general
concerns:
  properties: [artinian, t0, finite, rigid, has-isolated-point, has-closed-point,
    has-generic-point, has-focal-point, has-cut-point, homeomorphism-fixed-point-property,
    abelian-homeomorphism-group, finite-homeomorphism-group, nontrivial-point-stabilizers,
    collectionwise-hausdorff, pseudonormal, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.realize_double
---
## Statement

Let $X$ be an infinite [rigid](../properties/rigid.md)
[Artinian](../properties/artinian.md) [T₀](../properties/t0.md)
space. There is a non-T₀ Artinian space $Y$ with Kolmogorov quotient
homeomorphic to $X$, a finite [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
and a [trivial point stabilizer](../properties/nontrivial-point-stabilizers.md).

The cardinality, basis, local size, pseudonormality, local injective
path and cut point conclusions for
[finitely many nontrivial fibres](sparse-marked-indiscrete-fibres.md)
hold. The space $Y$ can be chosen to agree with $X$ on existence of
isolated and closed points, the [D-space property](../properties/van-douwen-d-space.md)
and [collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md).
There are also the following options, taken one at a time.

* If $X$ has a [generic point](../properties/has-generic-point.md),
  $Y$ can be chosen without isolated points while keeping the other
  agreements.
* If $X$ has a [focal point](../properties/has-focal-point.md),
  $Y$ can be chosen without closed points. In this case it still has
  an isolated point, is collectionwise Hausdorff and fails the D-space
  condition.

If $X$ has cut points and they are all isolated and nonclosed,
$Y$ also has a cut point whenever the
[isolated points are retained](indiscrete-fibres-retain-isolated-cuts.md).

## Proof

Double a point $d$ and use singleton
[fibres](indiscrete-fibres-prescribed-sizes.md) elsewhere. Usually
choose $d$ neither isolated nor closed, possible since
[only finitely many points are isolated or closed](infinite-marked-indiscrete-fibres.md).
For the two special choices take $d$ generic or focal, respectively.

A generic point belongs to every nonempty open set and hence is
the unique isolated point. Dually a focal point is the unique closed
point. Neither choice gives a clopen singleton, since there are
other points. The [tests for isolated and closed points](indiscrete-fibres-closed-isolated.md),
[collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md)
and the [D-space property](indiscrete-fibres-closed-kernels.md)
therefore give the stated alternatives.

The [finite fibre arguments](sparse-marked-indiscrete-fibres.md)
apply. Every homeomorphism preserves each fibre by rigidity of the
quotient. The only nonidentity homeomorphism swaps the two points over
$d$. It fixes every other point, while either point over $d$ has trivial
stabilizer. $\blacksquare$
