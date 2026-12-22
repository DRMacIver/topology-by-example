---
name: Unbounded finite fibres retaining local finiteness
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-isolated-point, has-closed-point, has-cut-point,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers, abelian-homeomorphism-group,
    torsion-homeomorphism-group, second-countable, weight-at-most-c, finitely-many-open-sets,
    locally-finite, locally-countable, pseudonormal, locally-injectively-path-connected]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.growing_middle
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space. Choose whether to retain isolated
points. There exists a non-T₀ Artinian space $Y$ with Kolmogorov
quotient homeomorphic to $X$ and the
[conclusions for one retained nonisolated point](indiscrete-fibres-retain-middle.md).
It has finite fibres of unbounded size. Its homeomorphism group
is nonabelian and contains an element of infinite order.

The spaces $X,Y$ have the same size and agree on local finiteness,
local countability and pseudonormality. The space $Y$ has infinitely
many open sets, is second countable exactly when $X$ is countable,
and has weight at most $\mathfrak c$ exactly when $|X|\le\mathfrak c$.
It fails local injective path connectedness. If $X$ has no cut point
then neither does $Y$.

## Proof

Retain one point that is neither isolated nor closed, and retain
the isolated points if requested. Only finitely many points have
been retained. Choose distinct remaining points $x_n$ for
$n=2,3,\ldots$ and use fibres of size $n$ over $x_n$. Give every
other unretained point a doubleton fibre.

The three-point fibre permits noncommuting permutations. There is
no uniform finite bound on fibre sizes, so the
[periodicity criterion](indiscrete-fibres-torsion.md) fails.
The size and local claims follow from the
[cardinality](indiscrete-fibres-cardinality.md),
[local size](indiscrete-fibres-local-sizes.md) and
[basis](indiscrete-fibres-bases.md) tests. Countable fibres give
the equivalence for [pseudonormality](indiscrete-fibres-pseudonormal.md).
There is a nonclosed isolated point of $X$, whose finite fibre
obstructs [local injective paths](indiscrete-fibres-local-injective-paths.md).
Finally, the image of a [cut point](indiscrete-fibres-cut-point.md)
must be a cut point. $\blacksquare$
