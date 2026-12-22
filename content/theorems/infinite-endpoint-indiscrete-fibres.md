---
name: Retaining whole sets of isolated or closed points over an infinite Artinian quotient
kind: general
concerns:
  properties: [artinian, t0, finite, finitely-many-open-sets, second-countable, weight-at-most-c,
    locally-finite, locally-countable, has-isolated-point, has-closed-point, has-cut-point,
    homeomorphism-fixed-point-property, abelian-homeomorphism-group, torsion-homeomorphism-group,
    collectionwise-hausdorff, pseudonormal, locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.realize_layers
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space, $\kappa$ an infinite cardinal and
$\alpha\in\{1,2,\kappa\}$. Choose whether to retain all closed points
and independently whether to retain one point that is neither isolated
nor closed.

There is a space $Y$ with Kolmogorov quotient homeomorphic to $X$,
having the same cardinal, basis, local size and homeomorphism group
bounds as in the [construction with exceptional fibres](infinite-marked-indiscrete-fibres.md).
In particular $Y$ is Artinian, $|Y|=\max(|X|,\kappa)$ and the
homeomorphism group is nonabelian and not torsion. If $X$ has no
[cut point](../properties/has-cut-point.md), neither does $Y$.

* $Y$ has an [isolated point](../properties/has-isolated-point.md)
  exactly when $\alpha=1$ or the closed points were retained and $X$
  has a clopen singleton.
* When the closed points are retained, $Y$ agrees with $X$ on existence
  of a [closed point](../properties/has-closed-point.md), the
  [D-space condition](../properties/van-douwen-d-space.md) and
  [collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md).
  Otherwise $Y$ has no closed point, fails the D-space condition and
  is collectionwise Hausdorff.
* $Y$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
  exactly when $\alpha=\kappa\geq\mathfrak c$.
* [Pseudonormality](../properties/pseudonormal.md) of $X$ implies that of
  $Y$, with the converse for countable $\kappa$. Retaining the closed
  points when $X$ fails to be collectionwise Hausdorff prevents
  pseudonormality of $Y$. Omitting them when $\kappa$ is uncountable
  ensures pseudonormality of $Y$.
* If the additional point was retained, $Y$ has the
  [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
  Otherwise this property of $Y$ implies the same property of $X$.

If $X$ has cut points and they are all isolated and nonclosed,
[retaining the non-closed isolated points](indiscrete-fibres-retain-isolated-cuts.md)
ensures that $Y$ also has a cut point.

## Proof

As in the [exceptional fibre construction](infinite-marked-indiscrete-fibres.md),
there is a non-closed isolated point, and there are two distinct points
$d,e$ neither isolated nor closed. Use
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size
$\alpha$ over every non-closed isolated point and singleton fibres over
all closed points if they are to be retained. Retain $d$ as a singleton
if desired. All remaining fibres, including the one over $e$, have size
$\kappa$. This gives the same bounds as before.

The [isolated and closed point criteria](indiscrete-fibres-closed-isolated.md)
give the first assertions. The [D-space test](indiscrete-fibres-closed-kernels.md)
and [collectionwise Hausdorff test](indiscrete-fibres-collectionwise-hausdorff.md)
use only those closed points with singleton fibres. In the
[local path test](indiscrete-fibres-local-injective-paths.md), each
non-closed isolated point requires $\alpha\geq\mathfrak c$. A clopen
singleton has fibre size one or $\kappa$, either of which then suffices.

The [pseudonormality test](indiscrete-fibres-pseudonormal.md) uses
countability of a point closure. Its inverse image can be countable
only when that closure is countable, with the converse for countable
fibres. If the closed points were retained and $X$ is not collectionwise
Hausdorff, two different closed points have a common generisation.
Their singleton fibres cannot be separated by disjoint open sets.

If the closed points were omitted, each nonempty closed subset of $Y$
contains a fibre of size $\kappa$. Indeed, starting at a non-closed
isolated point of $X$, take a strict specialisation. It cannot be isolated.
If one reaches $d$ or starts there, take one further strict
specialisation, again necessarily non-isolated. This gives the remaining
pseudonormality assertion.

Finally, if $d$ is retained, it is the only point neither isolated nor
closed with a singleton fibre, so the point over it is fixed by every
homeomorphism. Otherwise every homeomorphism of $X$ preserves the fibre
sizes. The [fixed-point criterion](indiscrete-fibres-fixed-points.md)
then shows that a fixed-point-free homeomorphism lifts to one of $Y$.
$\blacksquare$
