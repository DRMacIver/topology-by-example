---
name: The prescribed vectors are admissible
order: 1
status: lean
lean: TopologyByExample.SharpGraphs.nonempty_rowSkeleton
---
## Statement

There are subspaces $B_k$ and a linear map $\lambda$ as in the definition, with all the properties in the
[construction of transversal graphs](../../../theorems/transversal-graph-construction.md).

## Proof

For a countable set $I$ let $G_I$ be the space of all families in $W$ indexed by $I$, with the supremum norm. Put $M'=G_D\times(G_L)^{\mathbb N}\times(G_L)^{\mathbb N}$ with the product topology. Reading a family on
$\mathbb N\times L$ as the sequence of its rows makes $M$ a linear subspace of $M'$ with the subspace topology.

The separable metric space $W$ has at most $\mathfrak c$ elements, and so has $G_I$, since $\mathfrak c^{\aleph_0}=\mathfrak c$. Hence
$M'$ and $U$ have at most $\mathfrak c$ elements. They are Hausdorff.

It remains to check that the prescribed vectors $c$ are linearly independent in $M$. Consider a
vanishing linear combination and look at the entries of the two families at a fixed $p$. Only the three vectors for this $p$ contribute, and
we get
$$
r\,(\chi_1,0)+s\,(0,\chi_1)+t\,(\chi_{1/2},\chi_{1/2})=0\quad\text{ in }W^2
$$
with $r,s,t\in F$. On $(1/2,1]$ this says $r=s=0$, and then $t=0$. $\blacksquare$
