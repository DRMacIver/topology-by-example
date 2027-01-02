---
name: 'Finitely many points meeting every circle'
kind: general
concerns:
  properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, finitely-generated-homology]
status: lean
lean: TopologyByExample.CurveRank.Test.marks
---
## Statement

Suppose $Y$ satisfies either of the following conditions.

* $Y$ is [weak Hausdorff](../properties/weak-hausdorff.md) of [dimension at most one](../properties/dim-at-most-one.md).
* $Y$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

Let $R$ be a nonzero commutative ring with $H_1(Y;R)$ finitely
generated over $R$. For any finite $S\subseteq Y$ there is a finite
$T\subseteq Y\setminus S$ with $|T|\le\operatorname{rank}_R H_1(Y;R)$
such that $T$ meets the image of every continuous injection of the
[circle](../spaces/circle/index.md) into $Y$. Here rank is the
supremum of the sizes of linearly independent sets.

## Proof

Start with no marks. If a circle image misses all the marks so far,
mark a point of that image outside $S$. There is such a point since
the image is infinite. Every mark lies on its own circle and on none
of the later ones. The [bound on marked circles](curve-marked-circles-homology.md)
therefore stops the construction after at most
$\operatorname{rank}_R H_1(Y;R)$ steps. At that stage every circle
image meets the marked set. $\blacksquare$
