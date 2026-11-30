---
value: true
status: lean
lean: TopologyByExample.SingleUltrafilter.anticompactSpace_hyperfilter
---
We show that every compact set $K \subseteq X$ is finite. Suppose that $K$ is
infinite. Then $A = K \cap \mathbb{N}$ is infinite, so it is the union of two
disjoint infinite sets $A_0$ and $A_1$ (list $A$ in increasing order and take
the terms of even and of odd index). They cannot both belong to $F$, since
their intersection is empty; let $B$ be one of them that does not.

The set $B$ is closed, since its trace on $\mathbb{N}$ is $B \notin F$, so
$B = K \cap B$ is a closed subset of the compact set $K$ and is compact. Every
point of $B$ is a natural number, so isolated in $X$, and the open sets
$\{n\}$, $n \in B$, cover $B$. A finite subcover covers only finitely many
points, but $B$ is infinite. This contradiction shows that $K$ is finite.
$\blacksquare$
