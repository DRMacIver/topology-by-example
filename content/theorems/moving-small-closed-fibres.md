---
name: Doubling closed fibres while moving the marked isolated points
kind: general
concerns:
  properties: [artinian, t0, finite, finitely-many-open-sets, second-countable, weight-at-most-c,
    locally-finite, locally-countable, has-isolated-point, has-closed-point, has-cut-point,
    homeomorphism-fixed-point-property, abelian-homeomorphism-group, torsion-homeomorphism-group,
    nontrivial-point-stabilizers, collectionwise-hausdorff, pseudonormal,
    locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.Marks.small_closed
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md) that fails to be
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
Suppose $P$ is a set of [moving marks](infinite-moving-marked-indiscrete-fibres.md)
containing an isolated point and no closed point.

For every infinite cardinal $\kappa$ there is a space $Y$ with
Kolmogorov quotient homeomorphic to $X$ and the same size, basis,
local size and group bounds as in the
[construction with exceptional fibres](infinite-marked-indiscrete-fibres.md).
In particular $Y$ is Artinian of cardinality $\max(|X|,\kappa)$
with nonabelian homeomorphism group containing an element of
infinite order.

The space $Y$ has a fixed-point-free homeomorphism and all its
point stabilizers are nontrivial. It has isolated points and no
closed points. It has a cut point exactly when $P$ contains a cut
point of $X$. It is collectionwise Hausdorff and fails
[pseudonormality](../properties/pseudonormal.md), the
[D-space condition](../properties/van-douwen-d-space.md) and
[local injective path connectedness](../properties/locally-injectively-path-connected.md).

## Proof

Keep the marked isolated points as singleton fibres. Use
[doubletons at closed points](indiscrete-fibres-double-closed-endpoints.md)
and indiscrete fibres of size $\kappa$ everywhere else. There
are infinitely many points neither isolated nor closed, so this
last size occurs. The failure of collectionwise Hausdorffness of
$X$ gives two distinct closed points with a common generisation.
Their two doubletons are disjoint closed sets that cannot be
separated by open sets. As in the doubling construction this gives
the separation and local tests.

The given motion preserves the sizes and moves all singleton fibres,
so [lifts without fixed points](indiscrete-fibres-fixed-points.md).
A transposition on a different fibre fixes any given point.

Only the points over singleton fibres can be cut points. Conversely,
every marked cut point of $X$ is isolated. Indeed a separation of
the punctured space comes from two open sets whose intersection
is contained in the deleted singleton. If they are disjoint,
connectedness forces their union to omit this point, making it
closed. Thus they intersect precisely at the point, making it
isolated. All marked cuts therefore survive as singleton fibres.
$\blacksquare$
