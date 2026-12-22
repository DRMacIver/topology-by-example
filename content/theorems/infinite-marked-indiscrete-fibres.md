---
name: Exceptional fibres over an infinite Artinian space
kind: general
concerns:
  properties: [artinian, t0, finite, finitely-many-open-sets, second-countable, weight-at-most-c,
    locally-finite, locally-countable, has-isolated-point, has-closed-point, has-cut-point,
    homeomorphism-fixed-point-property, abelian-homeomorphism-group, torsion-homeomorphism-group,
    collectionwise-hausdorff, pseudonormal, locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.realize
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space. Choose an infinite cardinal $\kappa$
and two cardinals $\alpha,\beta\in\{1,2,\kappa\}$. Require $\beta=\kappa$
if $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
Also choose whether to retain a point that is neither isolated nor closed.

There is an Artinian space $Y$ with Kolmogorov quotient homeomorphic to $X$
and the following properties.

* $|Y|=\max(|X|,\kappa)$. It fails to be T₀ and has infinitely many
  open sets. It is [second countable](../properties/second-countable.md)
  exactly when $X$ is countable. Its
  [weight is at most the continuum](../properties/weight-at-most-c.md)
  exactly when $|X|\leq\mathfrak c$.
* It fails to be [locally finite](../properties/locally-finite.md).
  It is [locally countable](../properties/locally-countable.md) exactly
  when $X$ is locally countable and $\kappa=\aleph_0$.
* It has an [isolated point](../properties/has-isolated-point.md)
  exactly when $\alpha=1$ and a [closed point](../properties/has-closed-point.md)
  exactly when $\beta=1$. If $X$ has no
  [cut point](../properties/has-cut-point.md), neither does $Y$.
* It has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  exactly when $\alpha=1$, $\beta=1$ or the additional point was retained.
  Its homeomorphism group is neither
  [abelian](../properties/abelian-homeomorphism-group.md) nor
  [torsion](../properties/torsion-homeomorphism-group.md).
* It is collectionwise Hausdorff and fails the
  [D-space condition](../properties/van-douwen-d-space.md).
  For countable $\kappa$ it is [pseudonormal](../properties/pseudonormal.md)
  exactly when $X$ is. For uncountable $\kappa$ it is pseudonormal exactly
  when $\beta=\kappa$.
* It is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
  exactly when $\alpha=\kappa\geq\mathfrak c$.

## Proof

The isolated points are finite in number, since they belong to every
dense set and $X$ has a [finite dense set](artinian-implies-hereditarily-separable.md).
The closed points form an [Artinian T₁ subspace](artinian-t1-implies-finite.md)
and so are also finite in number. Choose distinct points $d,e$ of neither kind.

Choose an isolated non-closed point $a$. For instance, a minimal nonempty
open subset of the least open neighbourhood of $d$ is indiscrete and
therefore a singleton. Its point specialises to $d$ and cannot be closed.

If $\beta<\kappa$, choose $a$ so that it specialises to two distinct
closed points $b,c$. Indeed, failure of
[collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md)
on $X$ gives two such points with a common generisation. Choose an isolated
generisation of that point as above. Then $a$ is not closed and $b,c$
are not isolated.

Use [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size
$\alpha$ at $a$, size $\beta$ at $b$ when $\beta<\kappa$, and a singleton
at $d$ if it was retained. All other fibres have size $\kappa$, including
the fibre over $e$. This gives the
[cardinality](indiscrete-fibres-cardinality.md),
[local sizes](indiscrete-fibres-local-sizes.md) and
[basis properties](indiscrete-fibres-bases.md). The infinite fibre
[forces noncommutativity and an element of infinite order](indiscrete-fibres-infinite-actions.md).

The [isolated and closed point criteria](indiscrete-fibres-closed-isolated.md)
and [cut point criterion](indiscrete-fibres-cut-point.md) give the point
properties. A retained isolated or closed point is unique of its kind.
If neither is retained, a singleton over $d$ is the only singleton fibre.
Thus any singleton fibre forces a fixed point, and
[without one there is a fixed-point-free homeomorphism](indiscrete-fibres-fixed-points.md).
There is at most one closed point, giving collectionwise Hausdorffness.
The [D-space criterion](indiscrete-fibres-closed-kernels.md) fails since
there are no closed points in $Y$ or else $c$ has no closed specialisation
with a singleton fibre.

When $\kappa$ is countable, inverse images of countable sets are countable.
The [pseudonormality test](indiscrete-fibres-pseudonormal.md) therefore
agrees with the test for $X$. Suppose now that $\kappa$ is uncountable.
If $\beta<\kappa$, the disjoint closed fibres over $b,c$ cannot have
disjoint neighbourhoods, and the first is finite. Otherwise every
nonempty closed set in $Y$ contains a whole fibre of size $\kappa$.
Indeed, every point of $X$ specialises to a point outside $\{a,d\}$.
Starting at $a$ one can take a strict specialisation. On reaching $d$
one can take another, which cannot equal $a$ since $a$ is isolated.

Finally, the [local path criterion](indiscrete-fibres-local-injective-paths.md)
requires $\alpha\geq\mathfrak c$ since $a$ is not closed. In this case
every fibre over an isolated point has size at least $\mathfrak c$,
which suffices. $\blacksquare$
