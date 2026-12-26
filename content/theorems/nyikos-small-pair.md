---
name: Two points identified by every continuous real function in a small regular space
kind: general
status: lean
lean: TopologyByExample.Nyikos.exists_small_pair
concerns:
  properties: [regular-hausdorff, first-countable, separable]
---
## Statement

There is a [regular Hausdorff](../properties/regular-hausdorff.md),
[first countable](../properties/first-countable.md),
[separable](../properties/separable.md) space $J$ of cardinality at
most $\aleph_1$ with distinct points $a,b$ such that $f(a)=f(b)$ for
every continuous $f:J\to\mathbb R$.

## Proof

*The two ends.* Take the [small nonnormal space](nyikos-small-nonnormal.md)
$Y$ and disjoint closed sets $H,K$ in it having no disjoint open
neighbourhoods. In the [Jones chain](../glossary/jones-chain.md)
$J=J(Y,H,K)$ let $a$ and $b$ be the two ends. The space $Y$ is
regular because it has a clopen base. Hence $J$ is
[regular](jones-chain-regular.md) and [separable](jones-chain-separable.md),
the latter since $Y$ is nonempty and separable. The neighbourhood
bases in the chain give first countability and closed singletons,
so $J$ is Hausdorff by regularity. Countably many copies of $Y$
and the two ends give cardinality at most $\aleph_1$.

*The values at the ends.* For a continuous $f:J\to\mathbb R$ define
$F:Y\to\mathbb R^{\mathbb Z}$ by $F(y)_n=f([n,y])$. This is
continuous in the product topology since each coordinate is continuous.
The closures of $F(H)$ and $F(K)$ meet. Otherwise normality of the
product would give disjoint open neighbourhoods whose inverse images
separate $H$ and $K$. Here the product has a countable base of open
boxes restricting finitely many coordinates to intervals with rational
endpoints. It is regular by shrinking the intervals, and is therefore
[normal](regular-lindelof-implies-normal.md) since it is
[Lindelöf](second-countable-implies-lindelof.md).

Take $t$ in the intersection of the closures. On $F(H)$ the
coordinates $2k$ and $2k+1$ agree for each $k\in\mathbb Z$, and on
$F(K)$ the coordinates $2k-1$ and $2k$ agree. All these equalities
are closed conditions, so $t$ is a constant sequence, say with value
$r$. For every $\varepsilon>0$, on all sufficiently high levels the
values of $f$ lie within $\varepsilon$ of the value at $+\infty$.
For each such level the corresponding coordinate of $t$ is therefore
within the closed interval of radius $\varepsilon$ about $f(+\infty)$.
This gives $r=f(+\infty)$. All sufficiently low levels give
$r=f(-\infty)$ by the same closed interval argument. $\blacksquare$
