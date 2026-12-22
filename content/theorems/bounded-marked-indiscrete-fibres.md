---
name: Bounded finite fibres over an infinite Artinian quotient
kind: general
concerns:
  properties: [artinian, t0, finite, finitely-many-open-sets, second-countable, weight-at-most-c,
    locally-finite, locally-countable, has-isolated-point, has-closed-point, has-cut-point,
    homeomorphism-fixed-point-property, abelian-homeomorphism-group, torsion-homeomorphism-group,
    countable-homeomorphism-group, rigid, collectionwise-hausdorff, pseudonormal,
    locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.realize_bounded
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space and $n\geq 2$ an integer.
Choose a set of points to retain as follows.

* Retain all non-closed isolated points or none.
* Retain all closed points or none. If $X$ fails to be
  [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
  there is the additional option of retaining one suitably chosen
  closed point.
* Optionally retain one point that is neither isolated nor closed.

There is an Artinian space $Y$ with Kolmogorov quotient homeomorphic
to $X$, with the following properties.

* $Y$ has the same cardinality as $X$, fails to be T₀ and has infinitely
  many open sets. It is [second countable](../properties/second-countable.md)
  exactly when $X$ is countable and has
  [weight at most the continuum](../properties/weight-at-most-c.md)
  exactly when $|X|\leq\mathfrak c$.
* The two spaces agree on [local finiteness](../properties/locally-finite.md),
  [local countability](../properties/locally-countable.md) and
  [pseudonormality](../properties/pseudonormal.md).
  If $X$ has no [cut point](../properties/has-cut-point.md), neither
  does $Y$. The space $Y$ fails to be
  [locally injectively path connected](../properties/locally-injectively-path-connected.md).
* The isolated and closed points are precisely the points retained
  of the corresponding kinds. In particular, retaining all closed points
  also retains any clopen singleton.
* When all closed points are retained, $Y$ agrees with $X$ on the
  [D-space condition](../properties/van-douwen-d-space.md) and on
  collectionwise Hausdorffness. With the other options $Y$ fails the
  D-space condition and is collectionwise Hausdorff.
* The homeomorphism group of $Y$ is
  [uncountable](../properties/countable-homeomorphism-group.md).
  It is [torsion](../properties/torsion-homeomorphism-group.md)
  exactly when the group of $X$ is. For $n\geq 3$ it is nonabelian. For $n=2$
  and $X$ [rigid](../properties/rigid.md) it is
  [abelian](../properties/abelian-homeomorphism-group.md).
* Retaining a point neither isolated nor closed ensures the
  [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
  If this point is omitted and either all closed points or none were
  retained, that property in $Y$ implies the same property in $X$.

If $X$ has cut points and they are all isolated and nonclosed,
[retaining the non-closed isolated points](indiscrete-fibres-retain-isolated-cuts.md)
ensures that $Y$ also has a cut point.

## Proof

Use [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size
one over retained points and size $n$ elsewhere. When retaining one
closed point choose a member of a pair of distinct closed points with
a common generisation, as in the
[construction with exceptional fibres](infinite-marked-indiscrete-fibres.md).
In particular that point is not isolated.

The finite fibres preserve cardinality,
[local size](indiscrete-fibres-local-sizes.md) and pseudonormality, and
the [basis tests](indiscrete-fibres-bases.md) apply as before.
The [criteria for isolated and closed points](indiscrete-fibres-closed-isolated.md)
and [cut points](indiscrete-fibres-cut-point.md) give the point assertions.
A non-closed isolated point of $X$ always exists. Its finite fibre
violates the [local path criterion](indiscrete-fibres-local-injective-paths.md).
The arguments for [retaining whole sets of points](infinite-endpoint-indiscrete-fibres.md)
give the D-space, collectionwise Hausdorff and fixed-point assertions.
In the extra case of a single retained closed point the other member
of its pair violates the [D-space criterion](indiscrete-fibres-closed-kernels.md).
At most one point of $Y$ is closed in this case.

Only finitely many points of $X$ are isolated or closed. Infinitely many
fibres therefore have size $n$, allowing uncountably many independent
choices of transpositions. For $n\geq 3$ two transpositions with one
common point fail to commute. For $n=2$ over a rigid quotient every
homeomorphism preserves every fibre, where there are at most two
permutations, and these commute.

Finally, every fibre has size at most $n$ and only finitely many have
size different from $n$. Thus the
[periodicity test for nearly constant fibre sizes](indiscrete-fibres-periodicity.md)
applies.
$\blacksquare$
