---
name: A finite set of nontrivial fibres over an infinite Artinian quotient
kind: general
concerns:
  properties: [artinian, t0, finite, finitely-many-open-sets, second-countable, weight-at-most-c,
    locally-finite, locally-countable, has-isolated-point, has-closed-point, has-cut-point,
    homeomorphism-fixed-point-property, abelian-homeomorphism-group, finite-homeomorphism-group,
    nontrivial-point-stabilizers, rigid, collectionwise-hausdorff, pseudonormal,
    locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.realize_sparse
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space with
[finite homeomorphism group](../properties/finite-homeomorphism-group.md).
Choose an integer $n\geq 2$.

There is an Artinian space $Y$ with Kolmogorov quotient homeomorphic
to $X$ satisfying the following conditions.

* The space $Y$ is not T₀, has the cardinality of $X$ and has
  infinitely many open sets. It is
  [second countable](../properties/second-countable.md) exactly when $X$
  is countable and has [weight at most the continuum](../properties/weight-at-most-c.md)
  exactly when $|X|\leq\mathfrak c$.
* The two spaces agree on [local finiteness](../properties/locally-finite.md),
  [local countability](../properties/locally-countable.md) and
  [pseudonormality](../properties/pseudonormal.md). If $X$ has no
  [cut point](../properties/has-cut-point.md), neither does $Y$.
  The space $Y$ fails to be
  [locally injectively path connected](../properties/locally-injectively-path-connected.md).
* The homeomorphism group of $Y$ is finite and every
  [point stabilizer is nontrivial](../properties/nontrivial-point-stabilizers.md).
  The group is nonabelian for $n\geq 3$. It is
  [abelian](../properties/abelian-homeomorphism-group.md) for $n=2$
  when $X$ is [rigid](../properties/rigid.md).

One may retain all non-closed isolated points or none, and independently
all closed points or none. If $X$ is not
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
one can also choose to retain just one closed point. The isolated and
closed points of $Y$ correspond to the retained points of the respective
kinds, including any retained clopen singletons. Retaining all closed
points preserves collectionwise Hausdorffness and the
[D-space property](../properties/van-douwen-d-space.md) in both directions.
With the other choices $Y$ is collectionwise Hausdorff and fails the
D-space condition.

With any such choices one can arrange that $Y$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
If $X$ fails that property, one can instead make it fail in $Y$ whenever
all closed points or none are retained.

If $X$ has cut points and they are all isolated and nonclosed,
[retaining the non-closed isolated points](indiscrete-fibres-retain-isolated-cuts.md)
ensures that $Y$ also has a cut point.

## Proof

Use [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size
one at the retained points and size $n$ at the remaining isolated or
closed points. In the option of retaining a single closed point, choose
one of two distinct closed points with a common generisation.
The [bounded finite fibre construction](bounded-marked-indiscrete-fibres.md)
explains the assertions on isolated and closed points, separation,
D-spaces, cut points, local sizes, bases and local injective paths.
These arguments depend only on finiteness of the fibres and the
choices at isolated and closed points.

Only finitely many points of $X$ are isolated or closed. Choose distinct
points $d,e$ of neither kind and use fibres of size $n$ over their
whole orbits under the homeomorphism group. These are finite orbits
of points still neither isolated nor closed. Choose a point $z$ of
the same kind outside both orbits. Use fibres of size $n$ also over
the orbit of $z$ except at $z$ itself. All remaining fibres are
singletons.

Every homeomorphism of $Y$ induces a homeomorphism of $X$ preserving
the sizes of all fibres. Thus it fixes the point over $z$, since $z$
is the only member of its orbit carrying a singleton. For the alternative
construction, leave the whole orbit of $z$ with singleton fibres.
If all closed points or none are retained, the assignment of sizes
is then invariant under every homeomorphism of $X$. A fixed-point-free
homeomorphism [lifts to one of $Y$](indiscrete-fibres-fixed-points.md).

There are only finitely many nontrivial fibres, all finite. A
homeomorphism of $Y$ is determined by the induced map of $X$ and its
permutation of the finite union of nontrivial fibres. This gives the
finiteness assertion. A transposition in the fibre at $d$ or that at $e$
can always be chosen away from any given point, giving the stabilizer
assertion. Two transpositions sharing a point fail to commute for
$n\geq 3$. For $n=2$ over a rigid quotient all actions are independent
permutations of fibres of at most two points and therefore commute.
$\blacksquare$
