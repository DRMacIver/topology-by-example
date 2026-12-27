---
name: 'Escaping countably many two-coordinate tests'
order: 23
when: [no-bottom]
status: lean
lean: TopologyByExample.RayPowers.avoid_pairs
---
## Statement

Suppose $A$ has no least element. Let $(t_{ij})_{i,j\in J}$ be any
array in $A$ and $S\subseteq J$ countable. There is $x\in A^J$
such that for all distinct $i,j\in S$,
$$
x_i<t_{ij}\quad\text{or}\quad x_j<t_{ij}.
$$

## Proof

Order $S$ by an injection into $\mathbb N$. At each index $j\in S$
choose $x_j$ strictly below $t_{ij}$ and $t_{ji}$ for every earlier
index $i$. This is possible since there are finitely many earlier
indices and no least element. Choose freely off $S$. In either
ordering of a pair, the later index ensures the stated alternative. $\blacksquare$
