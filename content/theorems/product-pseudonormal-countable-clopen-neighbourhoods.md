---
name: Pseudonormality of products from countable clopen neighbourhoods
kind: general
concerns:
  properties: [regular, countable, locally-compact, sigma-compact, t2, pseudonormal]
  operators: [product]
status: lean
lean: TopologyByExample.LuzinHeights.pseudonormal_prod
---
## Statement

Let $X$ be a [regular](../properties/regular.md) space in which each
countable closed set is contained in a countable clopen set. If $Y$
is [locally compact](../properties/locally-compact.md),
[σ-compact](../properties/sigma-compact.md) and
[Hausdorff](../properties/t2.md), then the
[product](../operators/product.md) $X\times Y$ is
[pseudonormal](../properties/pseudonormal.md).

## Proof

Let $F,G$ be disjoint closed sets in the product with $F$ countable.

*Separation over a compact set.* For a compact set $K\subseteq Y$
put $H=F\cap(X\times K)$. The projection of $H$ to $X$ is countable
and closed, since projection from $X\times K$ to $X$ is closed by
compactness of $K$. Choose a countable clopen set $C$ containing
that projection.

The clopen subspace $C\times Y$ is
[regular](product-regular.md) since $Y$ is
[regular](t2-weakly-locally-compact-implies-regular.md).
It is [Lindelöf](sigma-compact-implies-lindelof.md) as a countable
union of σ-compact copies of $Y$. Hence it is
[normal](regular-lindelof-implies-normal.md). Separating $H$ from
$G\cap(C\times Y)$ there gives an open set $U$ containing $H$ whose
closure misses $G$. Since $C\times Y$ is clopen, $U$ is open and
has the same closure in the whole product.

*Combining the open sets.* Choose compact sets $K_n$ covering $Y$
with $K_0=\varnothing$ and $K_n\subseteq\operatorname{int}K_{n+1}$.
Indeed, given a compact cover $(L_n)_{n\in\mathbb N}$, at step $n$
cover $K_n\cup L_n$ by the interiors of finitely many compact
neighbourhoods and take their union as $K_{n+1}$.

For each $n$ choose $U_n$ as above for $K_{n+1}$ and set
$$
V_n=U_n\setminus(X\times K_n).
$$
These sets are open. Each point of $F$ belongs to $V_n$ when
$K_{n+1}$ is the first set containing its second coordinate.
The family is locally finite, since $X\times\operatorname{int}K_m$
misses all $V_n$ with $n\ge m$. Thus the closure of their union
is the union of their closures and misses $G$. The union and the
complement of its closure separate $F$ and $G$. $\blacksquare$
