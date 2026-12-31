---
name: Disjoint open sets and uncountable sets of tips
order: 2
status: lean
lean: TopologyByExample.LuzinTraces.Family.countable_of_disjoint
---
## Statement

In the Ψ-space of any family satisfying the [two conditions](../index.md),
if $U,V$ are disjoint open sets then at least one contains only
countably many tips.

## Proof

Suppose $U$ contains uncountably many tips. For each $p_j\in U$
the set $A_j\setminus U$ is finite. There are only countably many
finite subsets of $\mathbb N$, so there are uncountably many
such $j$ with the same finite exception $E$. Take a countably
infinite set $J$ of these indices. As a countable set of countable
ordinals, $J$ has a strict upper bound $b<\omega_1$.

If $p_i\in V$ and $i\ge b$, put $F=E\cup(A_i\setminus V)$.
The Luzin condition gives a $j\in J$ with a point of $A_j\cap A_i$
outside $F$. This point belongs to both $U$ and $V$, a contradiction.
Thus every tip in $V$ has index below $b$. $\blacksquare$
