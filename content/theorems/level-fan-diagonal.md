---
name: Fans over spaces with a Gδ diagonal
kind: general
concerns:
  properties: [gdelta-diagonal]
status: lean
lean: TopologyByExample.LevelFan.isGδ_diagonal
---
## Statement

If $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md),
then the [fan](level-fan-weight.md) $F(X,D)$ does too, for every
subset $D$ of $X$.

## Proof

Write the diagonal of $X$ as $\bigcap_j V_j$ with $V_j$ open in $X^2$.
Let $e_n(x)=(n,x)$ and put
$$
T_k=\{p\}\cup\bigcup_{n>k}e_n(X).
$$
For each $k,j\in\mathbb N$ the set
$$
W_{kj}=T_k^2\cup\bigcup_n(e_n\times e_n)(V_j)
$$
is open, since $T_k$ is open and each level is an open copy of $X$.
It contains the diagonal of the fan.

Given two distinct points, at least one lies in a level $k$. Taking
this $k$ excludes the pair from $T_k^2$. If the other point is outside
level $k$, then every $W_{kj}$ misses the pair. If both points lie
in level $k$, choose $j$ so that $V_j$ misses their pair of coordinates.
Thus $\bigcap_{k,j}W_{kj}$ is precisely the diagonal. $\blacksquare$
