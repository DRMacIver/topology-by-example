---
name: 'Networks from restrictions of pointwise functions'
kind: general
concerns: {properties: [second-countable, countable-network]}
status: lean
lean: TopologyByExample.PrueferFunction.network_bound
---
## Statement

Let $\kappa$ be an infinite cardinal. Suppose $X$ has a family
of at most $\kappa$ [second countable](../properties/second-countable.md)
subspaces such that every finite subset of $X$ is contained in one
of them. Then the network weight of
[$C_p(X,\mathbb R)$](../operators/pointwise-function-space.md)
is at most $\kappa$.

## Proof

For each subspace $R$ in the family choose a
[countable network](pointwise-function-space-countable-network.md)
in $C_p(R,\mathbb R)$. Pull its members back under restriction of
functions to $R$, obtaining at most $\kappa$ sets in all.

Given a function $f$ and an open neighbourhood $U$, choose a basic
neighbourhood inside $U$ testing finitely many coordinates. Take
$R$ containing them all. The same tests give an open neighbourhood
of $f|_R$ in $C_p(R,\mathbb R)$. A network member containing $f|_R$
inside that neighbourhood pulls back to a set containing $f$ inside
$U$, as required. $\blacksquare$
