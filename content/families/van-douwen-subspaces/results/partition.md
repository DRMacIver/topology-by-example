---
name: Partitioning a dense subspace into two dense sets
order: 7
when: [dense]
status: lean
lean: TopologyByExample.VanDouwen.dense_partition
---
## Statement

If $S$ is dense in $X$, some $T\subseteq S$ has both $T$ and
$S\setminus T$ dense in $S$.

## Proof

Since $S$ is [positive](density.md), take distinct branches $A_n$
meeting $S$ in infinite sets. The sets
$$
B_n=(S\cap A_n)\setminus\bigcup_{i<n} A_i
$$
are disjoint and infinite by almost disjointness. Split each $B_n$
into two infinite parts and take $T$ to be the union of the first
parts. Both $T$ and $S\setminus T$ meet each $A_n$ infinitely.
Thus both are positive and hence dense in $X$, so dense in $S$.
$\blacksquare$
