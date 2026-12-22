---
name: Doubling closed points in an Artinian space
kind: general
concerns:
  properties: [artinian, t0, finite, finitely-many-open-sets, second-countable, weight-at-most-c,
    locally-finite, locally-countable, has-isolated-point, has-closed-point, has-cut-point,
    homeomorphism-fixed-point-property, abelian-homeomorphism-group, torsion-homeomorphism-group,
    collectionwise-hausdorff, pseudonormal, locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.realize_doubled
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space which fails to be
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
For each infinite cardinal $\kappa$ there is a space $Y$ with Kolmogorov
quotient homeomorphic to $X$ and the same cardinal, basis, local size
and group bounds as in the
[construction with exceptional fibres](infinite-marked-indiscrete-fibres.md).
In particular $Y$ is Artinian of cardinality $\max(|X|,\kappa)$, and
its homeomorphism group is nonabelian and contains an element of infinite order.

The space $Y$ is collectionwise Hausdorff, has isolated points and has
no closed points. It fails [pseudonormality](../properties/pseudonormal.md),
the [D-space condition](../properties/van-douwen-d-space.md) and
[local injective path connectedness](../properties/locally-injectively-path-connected.md).
If $X$ has a nonclosed isolated cut point, then $Y$ has a cut point.
If $X$ has no cut point, neither does $Y$.

One can require that $Y$ have the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
If some homeomorphism of $X$ moves every nonclosed isolated point,
one can instead require that $Y$ fail this property.

## Proof

Failure of collectionwise Hausdorffness gives [two distinct closed
points with a common generisation](indiscrete-fibres-collectionwise-hausdorff.md).
Each point has an isolated generisation, so we may take this common
generisation to be isolated. It cannot be closed. As in the
[construction with exceptional fibres](infinite-marked-indiscrete-fibres.md),
there are also two distinct points $d,e$ which are neither isolated nor closed.

Use [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size two
over each closed point and size one over every nonclosed isolated point.
Optionally retain $d$ as a singleton. Give all remaining points fibres of
size $\kappa$, including the point $e$ which ensures the indicated bounds.

The [endpoint test](indiscrete-fibres-closed-isolated.md) gives isolated
points and no closed points. This makes collectionwise Hausdorffness
vacuous and rules out a [closed discrete kernel](indiscrete-fibres-closed-kernels.md).
The isolated singleton fibres obstruct
[local injective paths](indiscrete-fibres-local-injective-paths.md)
and [retain nonclosed isolated cut points](indiscrete-fibres-retain-isolated-cuts.md).
The two closed points with a common generisation give disjoint two-point
closed sets in $Y$. Every neighbourhood of either contains the fibre over
their common generisation, so these sets witness failure of pseudonormality.

If retained, $d$ is the only point neither isolated nor closed with a
singleton fibre, so every homeomorphism fixes its representative.
Otherwise the fibre sizes are invariant under all homeomorphisms of $X$.
By the [fixed-point criterion](indiscrete-fibres-fixed-points.md),
a homeomorphism moving every singleton fibre lifts to one without fixed
points. $\blacksquare$
