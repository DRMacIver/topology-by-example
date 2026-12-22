---
name: Retaining one closed point with an infinite fibre elsewhere
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-generic-point, has-focal-point,
    has-isolated-point, has-closed-point, has-cut-point, collectionwise-hausdorff,
    pseudonormal, van-douwen-d-space, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers, locally-injectively-path-connected, locally-finite,
    locally-countable, second-countable, weight-at-most-c, finitely-many-open-sets,
    abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.endpoint_large
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space with a closed point and either a
generic point or a focal point. Choose an infinite cardinal $\kappa$.
Prescribe whether to retain all isolated points or none, and whether
the resulting space should be
[locally injectively path connected](../properties/locally-injectively-path-connected.md).
The latter requires retaining no isolated point and $\kappa\ge\mathfrak c$.

There is a non-T₀ Artinian space $Y$ with Kolmogorov quotient
homeomorphic to $X$ meeting these prescriptions and the
[conclusions for one retained closed point](indiscrete-fibres-retain-one-closed-point.md).
It has cardinality $\max(|X|,\kappa)$ and the basis and local
size bounds of the [infinite fibre construction](infinite-marked-indiscrete-fibres.md).
Its point stabilizers are all nontrivial and its group is nonabelian
with an element of infinite order.

## Proof

Give one closed point a singleton fibre. Among isolated points,
use singleton fibres if they are to be retained, fibres of size
$\kappa$ if local injective path connectedness is required, and
doubletons otherwise. Give every remaining point a fibre of size
$\kappa$. These choices are compatible since no singleton is clopen.
The [local injective path test](indiscrete-fibres-local-injective-paths.md)
gives precisely the prescribed outcome.

Only [finitely many points are isolated or closed](infinite-marked-indiscrete-fibres.md),
so there are at least two fibres of size $\kappa$. A transposition
in one or the other fixes any specified point. An infinite fibre
gives [noncommuting permutations and infinite order](indiscrete-fibres-infinite-actions.md).
The largest fibre size gives the
[cardinality](indiscrete-fibres-cardinality.md),
[local bounds](indiscrete-fibres-local-sizes.md) and
[basis bounds](indiscrete-fibres-bases.md). $\blacksquare$
