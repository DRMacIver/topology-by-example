---
name: 'Passing to the nonisolated points of a weakly σ-discrete $T_{1/2}$ space'
kind: general
concerns:
  properties: [weakly-first-countable, weakly-sigma-discrete, t-half, t1, locally-countable]
status: lean
lean: TopologyByExample.RadialMore.Weak.local_half
---
## Statement

Let $X$ be [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md) and
[$T_{1/2}$](../properties/t-half.md). To show that its subspace of
nonisolated points is [locally countable](../properties/locally-countable.md),
it suffices to show local countability of each closed
[$T_1$](../properties/t1.md) subspace with the first two properties.

## Proof

The nonisolated points form a closed subspace $Y$, since the isolated
points are open singletons. Every point of $Y$ is a closed singleton
by $T_{1/2}$. Restricting each discrete layer to $Y$ retains
[weak σ-discreteness](continuous-injections-weakly-sigma-discrete.md).

A decreasing weak base $B_n(y)$ in $X$ gives the weak base
$Y\cap B_n(y)$ in $Y$. A relatively open set contains such a set
at each of its points. Conversely, adjoining $X\setminus Y$ to a
set satisfying this condition gives a set that passes the weak base
test in $X$. Thus $Y$ is among the subspaces under consideration. $\blacksquare$
