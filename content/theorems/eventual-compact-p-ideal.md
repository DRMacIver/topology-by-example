---
name: 'A $P$-ideal from eventual compact selections'
kind: general
concerns:
  properties: [k1-space, k-menger, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.directed
---
## Statement

Let $X$ be [compactly coherent](../properties/k1-space.md) and admit
[eventual finite selections for compact covers](eventual-compact-groupable.md).
Then the compact-finite sets form a
[$P$-ideal](compact-finite-p-ideal-dichotomy.md). In other words, for
each sequence $D_n$ of sets meeting every compact subset finitely,
there is such a set $D$ with $D_n\setminus D$ finite for every $n$.

## Proof

For each $n$ take the family of all open sets meeting $D_n$ finitely.
Each point has such a neighbourhood by the
[local finiteness argument](compact-finite-p-ideal-dichotomy.md).
Each compact set is covered by finitely many such neighbourhoods, whose
union still belongs to the family.

Choose finite subfamilies $\mathcal V_n$ catching each compact set
eventually. If the whole space is available, choose it at that round.
Put
$$
D=\bigcup_n\left(D_n\setminus\bigcup\mathcal V_n\right).
$$
Only finitely many points are removed from each $D_n$. A compact
set meets only finitely many terms in this union, and its intersection
with each is finite. $\blacksquare$
