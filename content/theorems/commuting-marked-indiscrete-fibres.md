---
name: Doubletons preserving commutativity over an infinite Artinian quotient
kind: general
concerns:
  properties: [artinian, t0, finite, finitely-many-open-sets, second-countable, weight-at-most-c,
    locally-finite, locally-countable, has-isolated-point, has-closed-point, has-cut-point,
    homeomorphism-fixed-point-property, abelian-homeomorphism-group, finite-homeomorphism-group,
    torsion-homeomorphism-group, nontrivial-point-stabilizers, collectionwise-hausdorff,
    pseudonormal, locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.realize_commuting
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md) with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Call a point $x$ controlled if there is a point $z$, neither isolated
nor closed, such that every homeomorphism fixing $z$ fixes $x$.

Choose whether to retain all non-closed isolated points or none.
Independently, retain all closed points or none, or just one if $X$
fails to be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
Omitting the non-closed isolated points requires all isolated points
to be controlled. Omitting any closed points requires all closed
points to be controlled.

There is an Artinian space $Y$ with Kolmogorov quotient homeomorphic
to $X$ satisfying the following conditions.

* The space $Y$ is not T₀ and has size $|X|$. It has infinitely
  many open sets. It is [second countable](../properties/second-countable.md)
  exactly when $X$ is countable and has
  [weight at most the continuum](../properties/weight-at-most-c.md)
  exactly when $|X|\leq\mathfrak c$.
* [Local finiteness](../properties/locally-finite.md),
  [local countability](../properties/locally-countable.md) and
  [pseudonormality](../properties/pseudonormal.md) agree in $X$ and $Y$.
  If $X$ has no [cut point](../properties/has-cut-point.md),
  neither does $Y$. Local [injective path connectedness](../properties/locally-injectively-path-connected.md)
  fails in $Y$.
* The isolated and closed points of $Y$ correspond to the retained
  points of the respective kinds, including any clopen singletons
  retained among the closed points. Retaining all closed points
  preserves collectionwise Hausdorffness and the
  [D-space property](../properties/van-douwen-d-space.md) in both
  directions. Otherwise $Y$ is collectionwise Hausdorff and fails
  the D-space condition.
* The homeomorphism group of $Y$ is abelian and satisfies the
  [fixed-point property for homeomorphisms](../properties/homeomorphism-fixed-point-property.md).
  Every [point stabilizer](../properties/nontrivial-point-stabilizers.md)
  is nontrivial. The two groups agree on
  [finiteness](../properties/finite-homeomorphism-group.md) and
  [torsion](../properties/torsion-homeomorphism-group.md).

If $X$ has cut points and they are all isolated and nonclosed,
[retaining the non-closed isolated points](indiscrete-fibres-retain-isolated-cuts.md)
ensures that $Y$ also has a cut point.

## Proof

Use [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) over $X$.
Double the omitted isolated and closed points. When retaining a single
closed point by choice, take one of two distinct closed points with
a common generisation, so it is not isolated.

The isolated and closed points form a finite set. For each omitted
point choose a controlling point as above. Include at least one point
neither isolated nor closed in this list, even when no points were
omitted. Each orbit is finite since $X$ is Artinian and T₀. In each
orbit represented in the list, double every point except one. Then
choose two further points, neither isolated nor closed, in distinct
orbits disjoint from those used so far. Double these two points
alone in their orbits. All remaining fibres are singletons.

Every homeomorphism of $Y$ induces one of $X$ preserving fibre sizes.
In each orbit represented in the list it fixes the only point over
which the fibre is a singleton. Since the group of $X$ is abelian,
it fixes the entire orbit pointwise. Thus all omitted isolated and
closed points are fixed too. In each of the two further orbits it
fixes the only doubled point.

Every doubleton is therefore preserved individually, so the actions
on it commute. On singletons commutativity follows from that on $X$.
The retained singleton in any orbit represented in the list supplies
a common fixed point, and transposing the two points of a doubleton
away from a prescribed point gives its nontrivial stabilizer.

The [finite set of exceptional fibres](sparse-marked-indiscrete-fibres.md)
argument gives the topological assertions, since it uses only
the choices at isolated and closed points and the finite fibre sizes.
The group comparisons follow from the
[finiteness](indiscrete-fibres-finite-group.md) and
[periodicity](indiscrete-fibres-periodicity.md) tests. $\blacksquare$
