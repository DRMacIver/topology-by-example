---
name: 'Common gap bounds below $\mathfrak b$'
order: 19
status: lean
lean: TopologyByExample.GammaTowers.Chain.gaps_of_bounding
---
## Statement

If [$\mathfrak b>\aleph_1$](../../../axioms/bounding-number-aleph-one.md),
there is a [common gap bound](gaps.md) for the increments.

## Proof

For each $i$ let $g_i(k)$ be the least member of $E_i$
greater than $k$. This is defined for all $k$ since each
[increment is infinite](successors.md). There are at most
$\aleph_1$ such functions. By the definition of $\mathfrak b$
one function $F$ eventually dominates each of them and thus
bounds the gaps. $\blacksquare$
