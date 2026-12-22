---
value: true
status: lean
lean: TopologyByExample.RoyLattice.hasDispersionPoint_upper
---
*The space is connected.* Let $A$ be a clopen set with $\omega\notin A$, and suppose that $A\ne\varnothing$. Some tail $T_n$ is disjoint from $A$, so there is a largest $i$ such that $A$ contains a point $(r,i)$. Choose $a<r<b$ with $B(r,i;a,b)\subseteq A$, and choose $s\in C_{i+1}\cap(a,b)$. Let $j$ be the even one of the numbers $i$ and $i+1$. Every basic neighbourhood of $(s,i+1)$ contains points $(u,j)$ with $u\in(a,b)$, and these are in $B(r,i;a,b)$ too. So $(s,i+1)\in\overline A=A$. This contradicts the choice of $i$. So every nonempty clopen set contains $\omega$, and the space is connected.

*The complement of $\omega$ is totally disconnected.* It is a subspace of [Roy's lattice subspace](../roy-lattice-subspace/index.md), which is [totally separated](../roy-lattice-subspace/totally-separated.md) and hence [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md). A connected subset of it is a connected subset of the larger space, so it has at most one point. $\blacksquare$
