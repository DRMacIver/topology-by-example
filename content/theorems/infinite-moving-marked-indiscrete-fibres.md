---
name: Moving all singleton fibres over an infinite Artinian quotient
kind: general
concerns:
  properties: [artinian, t0, finite, finitely-many-open-sets, second-countable, weight-at-most-c,
    locally-finite, locally-countable, has-isolated-point, has-closed-point, has-cut-point,
    locally-injectively-path-connected, collectionwise-hausdorff, van-douwen-d-space, pseudonormal,
    finite-homeomorphism-group, countable-homeomorphism-group, abelian-homeomorphism-group,
    torsion-homeomorphism-group, nontrivial-point-stabilizers, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.Marks.realize
---
## Statement

Mark a proper subset $P$ of an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space $X$. Suppose some nonidentity
homeomorphism preserves $P$ and moves every member of $P$.
Suppose also that $X$ has a nonclosed isolated point, which can be
chosen marked if any isolated point is marked.

Give the marked points singleton fibres and all other points
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of a
common size $\kappa\ge 2$. For $\kappa=2$ assume that all homeomorphisms
of $X$ preserving $P$ commute with one another and fix each point
outside $P$.

The resulting space $Y$ has a
[fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md)
and [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).
Its homeomorphism group is abelian exactly when $\kappa=2$.
It is uncountable if $X\setminus P$ is infinite, and finite if
$X\setminus P$, $\kappa$ and the homeomorphism group of $X$ are
all finite. It is torsion if $\kappa$ is finite and the group of
$X$ is torsion. An infinite fibre or a homeomorphism of infinite
order preserving $P$ rules out torsion.

The space $Y$ is not T₀ and has Kolmogorov quotient $X$. Its size is
$\max(|X|,\kappa)$. It has infinitely many open sets, is second
countable exactly when $X$ is countable, and has weight at most
$\mathfrak c$ exactly when $|X|\le\mathfrak c$. Local finiteness
holds exactly when $X$ is locally finite and $\kappa$ finite.
The same holds with countability in place of finiteness.

* The isolated, closed and cut points are exactly the points over
  marked points of the corresponding kinds.
* The space is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
  exactly when no two distinct marked closed points share a generisation.
* It is a [D-space](../properties/van-douwen-d-space.md) exactly
  when $X$ is a D-space and every closed point of $X$ is marked.
* It is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
  exactly when $\kappa\ge\mathfrak c$ and no isolated point is marked.

[Pseudonormality](../properties/pseudonormal.md) passes from $X$ to $Y$,
and the converse holds for countable $\kappa$. For uncountable $\kappa$,
it suffices that every point of $X$ specialise to an unmarked point.
For any $\kappa$, pseudonormality fails if two points with a common
generisation have disjoint closures, one countable and entirely marked.

## Proof

The [size](indiscrete-fibres-cardinality.md),
[local size](indiscrete-fibres-local-sizes.md) and
[basis](indiscrete-fibres-bases.md) tests apply since $\kappa$
is the largest fibre size. On a T₀ Alexandrov space the least
neighbourhoods form a basis of distinct sets which every basis must
contain.

Exactly the symmetries preserving $P$ preserve fibre sizes.
The given symmetry [lifts without fixed points](indiscrete-fibres-fixed-points.md)
because all its fixed points have nonsingleton fibres. Its existence
excludes a [trivial point stabilizer](indiscrete-fibres-trivial-stabilizer.md).
For doubletons our assumption gives [commutativity](indiscrete-fibres-abelian.md).
Larger fibres already admit noncommuting permutations. The remaining
group assertions follow from the [group size](indiscrete-fibres-small-groups.md)
and [periodicity](indiscrete-fibres-torsion.md) tests.

The [endpoint](indiscrete-fibres-closed-isolated.md),
[cut point](indiscrete-fibres-cut-point.md) and
[collectionwise Hausdorff](indiscrete-fibres-collectionwise-hausdorff.md)
tests give the first two assertions in the list. For a
[closed discrete kernel](indiscrete-fibres-closed-kernels.md)
every point must specialise to a marked closed point. Applying this to
the closed points themselves shows why all must be marked. For
[local injective paths](indiscrete-fibres-local-injective-paths.md),
a nonclosed isolated point requires a fibre of size at least
$\mathfrak c$. By our hypothesis on isolated points this is possible
at all such points precisely under the stated condition.

Finally apply the [pseudonormality test](indiscrete-fibres-pseudonormal.md).
A countable closed set upstairs projects onto a countable closed set
and contains whole fibres. A countable closed set downstairs has
countable preimage when all its fibres are countable. In particular,
for uncountable $\kappa$ a countable closed set upstairs can lie only
over marked points. If every point specialises to an unmarked one
there can be no such nonempty set. Two disjoint closures as in the
statement have disjoint closed preimages, one countable, but every
neighbourhood of either contains the fibre of the common
generisation. $\blacksquare$
