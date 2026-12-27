---
name: 'Obstruction to a regular diagonal'
order: 16
when: [rich]
status: lean
lean: TopologyByExample.TwinPatches.Carrier.not_regular_diagonal
---
## Statement

In a rich system, the diagonal of $K$ is not the intersection
of the closures of countably many open neighbourhoods of itself.

## Proof

Given such neighbourhoods $U_n$, use the
[countable list](paired-limits.md). Label $d_j$ by the bits
indexed by $(n,i)\in\mathbb N^2$ recording whether
$(d_i,d_j)\in U_n$. Write $x,y$ for the distinct limits given by
the list property. We show $(x,y)\in\overline{U_n}$ for every $n$.

Fix neighbourhoods $V,W$ of $x,y$. Since $(x,x)\in U_n$, choose
$d_i\in V$ far enough along the first sequence that
$(d_i,d_j)\in U_n$ for every sufficiently late term $d_j$ of
that sequence. At the fixed position $(n,i)$ both label sequences
have the same limiting bit. Thus $(d_i,d_j)\in U_n$ also holds
for every sufficiently late term of the second sequence. Some
such $d_j$ lies in $W$, as required. $\blacksquare$
