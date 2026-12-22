---
name: Doubletons over isolated points while retaining every closed point
kind: general
concerns:
  properties: [artinian, t0, finite, finitely-many-open-sets, second-countable,
    weight-at-most-c, locally-finite, locally-countable, has-isolated-point, has-closed-point,
    has-cut-point, locally-injectively-path-connected, collectionwise-hausdorff, van-douwen-d-space,
    pseudonormal, homeomorphism-fixed-point-property, abelian-homeomorphism-group,
    torsion-homeomorphism-group, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.Marks.small_isolated_all
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md) with a set of
[moving marks](infinite-moving-marked-indiscrete-fibres.md).
Suppose every closed point is marked, no isolated point is
marked and infinitely many points are unmarked.

For an infinite cardinal $\kappa$, give the marked points singleton
fibres, the isolated points doubleton fibres and all other points
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size
$\kappa$. The resulting space $Y$ has Kolmogorov quotient $X$ and
the size, basis and local size bounds of the
[construction with exceptional fibres](infinite-marked-indiscrete-fibres.md).
In particular $|Y|=\max(|X|,\kappa)$. Its homeomorphism group is
nonabelian, contains an element of infinite order and has nontrivial
point stabilizers. A fixed-point-free homeomorphism exists.

The space $Y$ has no isolated point and fails
[local injective path connectedness](../properties/locally-injectively-path-connected.md).
It agrees with $X$ on the existence of a closed point, collectionwise
Hausdorffness and the [D-space property](../properties/van-douwen-d-space.md).
It has a cut point exactly when some cut point of $X$ is marked.
It fails pseudonormality if two points with a common generisation
have disjoint closures, one countable and entirely marked.

## Proof

Only finitely many points of $X$ are isolated, so some unmarked
point has a fibre of size $\kappa$. The
[argument for doubletons over isolated points](moving-double-isolated-points.md)
therefore gives the size, group, local path and cut point conclusions
and the obstruction to pseudonormality. Every closed point has a
singleton fibre. Thus the [closed point](indiscrete-fibres-closed-isolated.md),
[separation](indiscrete-fibres-collectionwise-hausdorff.md) and
[closed discrete kernel](indiscrete-fibres-closed-kernels.md)
tests give the same answers as for the identity map of $X$.
$\blacksquare$
