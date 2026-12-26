---
name: Exponentiation below the tower number
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.two_pow_le_continuum_of_lt_towerNumber
---
## Statement

For every cardinal $\kappa$ below the
[tower number](../axioms/tower-number-aleph-one.md) $\mathfrak t$,
we have $2^\kappa\le\mathfrak c$.

## Proof

For $\kappa=0$ the inequality is immediate. Suppose $\kappa>0$.
Index a binary tree by the binary sequences of length less than $\kappa$.
At each node take an infinite subset of $\mathbb N$ almost contained
in every set chosen along the path to it. At the root take $\mathbb N$.
At each node split its chosen set into two disjoint infinite pieces, one for each outgoing edge.
Use the pieces on the edges as the sets chosen along a path.

Here almost inclusion allows finitely many exceptions. The edge sets
along a path decrease strictly under almost inclusion, since the unused
piece at each split is infinite and almost contained in each earlier
edge set. The path has length below $\mathfrak t$, so it has an infinite
almost lower bound. This justifies each step of the construction.

Choose such a lower bound also for every full branch of length $\kappa$.
At the first difference between two branches they take disjoint pieces,
so their lower bounds have finite intersection. Thus we have assigned
distinct subsets of $\mathbb N$ to all $2^\kappa$ branches. $\blacksquare$
