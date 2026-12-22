---
name: Enlarging the fibres over a space with a generic point and a nonfocal closed point
kind: general
concerns:
  properties: [artinian, t0, finite, has-generic-point, has-focal-point, finitely-many-open-sets,
    second-countable, weight-at-most-c, locally-finite, locally-countable, has-isolated-point,
    has-closed-point, has-cut-point, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers, abelian-homeomorphism-group, torsion-homeomorphism-group,
    collectionwise-hausdorff, pseudonormal, locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.thick_generic
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md) with a [generic point](../properties/has-generic-point.md)
and a closed point, but no [focal point](../properties/has-focal-point.md).

For each infinite cardinal $\kappa$ there is a space $Y$ with Kolmogorov
quotient homeomorphic to $X$ and the same cardinal, basis, local size
and group bounds as in the
[construction with exceptional fibres](infinite-marked-indiscrete-fibres.md).
In particular $Y$ is Artinian of cardinality $\max(|X|,\kappa)$ and
its homeomorphism group is nonabelian and contains an element of
infinite order.

The space $Y$ has no isolated, closed or cut points. It is
collectionwise Hausdorff but fails pseudonormality and the
[D-space condition](../properties/van-douwen-d-space.md).
It has a fixed-point-free homeomorphism, and every point has a
nontrivial stabiliser.

One can require that $Y$ fail to be
[locally injectively path connected](../properties/locally-injectively-path-connected.md).
For $\kappa\ge\mathfrak c$ one can instead require that it have
this property.

## Proof

Choose a closed point $d$ and replace it by two points. Use
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size
$\kappa$ elsewhere, with the option of giving each isolated point a
doubleton fibre instead. The space $X$ has points neither closed nor
isolated, [ensuring the size bounds](infinite-marked-indiscrete-fibres.md).

Only [singleton fibres](indiscrete-fibres-closed-isolated.md) can
supply isolated or closed points, and the same holds for
[cut points](indiscrete-fibres-cut-point.md). Collectionwise
Hausdorffness is therefore vacuous. The
[D-space condition](indiscrete-fibres-closed-kernels.md) would require
a singleton fibre over $d$.

Some $x\in X$ does not specialise to $d$. Its closure and $\{d\}$
have disjoint closed preimages, one a doubleton. Any neighbourhoods
of the two preimages contain the fibre of the generic point, ruling out
pseudonormality.

The identity on $X$ [lifts without fixed points](indiscrete-fibres-fixed-points.md)
since every fibre has more than one point. Each point is fixed by
a transposition in another fibre. Finally, $X$ has an isolated point
by Artinianity and the T₀ property, and none can be closed since a
generic point belongs to every nonempty open set. Thus shrinking
the isolated fibres rules out
[local injective paths](indiscrete-fibres-local-injective-paths.md),
while leaving them of size $\kappa\ge\mathfrak c$ gives the property.
$\blacksquare$
