---
name: 'Countability of Sierpiński images of completely Baire spaces'
kind: general
concerns:
  properties: [completely-baire, hereditarily-lindelof, hereditarily-separable, countable, t1]
status: lean
lean: TopologyByExample.DensityPowers.countable_range
---
## Statement

Suppose $X$ is [completely Baire](../properties/completely-baire.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and [hereditarily separable](../properties/hereditarily-separable.md).
Let $Y$ be [$T_1$](../properties/t1.md) and carry an outer regular
measure $\mu$ vanishing on singletons. If $f:X\to Y$ is continuous
and $f(X)$ meets each $\mu$-null set in at most countably many points,
then $f(X)$ is countable.

Here $\mu$ is *outer regular* if the measure of each measurable set is
the infimum of the measures of the open sets containing it.

## Proof

Let $O$ be the union of all open sets with countable image. Since
$O$ is Lindelöf it is already the union of countably many such sets,
so $f(O)$ is countable.

Suppose $K=X\setminus O$ is nonempty. This closed subspace is
separable and Baire. Applying the
[open fibre argument](sierpinski-images-open-fibre.md) to $f|_K$,
choose an open $U\subseteq X$ such that $U\cap K$ is nonempty and
$f$ is constant there. Then $f(U)$ adds at most one point to
$f(O)$, hence is countable. This forces $U\subseteq O$, a
contradiction. $\blacksquare$
