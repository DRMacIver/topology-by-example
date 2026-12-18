---
name: Euclidean embeddings from finite open covers
kind: general
concerns: {properties: [embeddable-in-euclidean-space, normal, t1]}
status: lean
lean: TopologyByExample.EuclideanEmbeddable.finite_open_cover
---
## Statement

A [normal](../properties/normal.md) [$T_1$](../properties/t1.md)
space $X$ admitting a finite open cover by spaces
[embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md)
is itself embeddable in Euclidean space.

## Proof

Let $(U_i)$ be the cover. By normality choose an open cover $(V_i)$
and a closed cover $(K_i)$ with
$$
K_i\subseteq V_i\subseteq\overline{V_i}\subseteq U_i.
$$
Choose continuous real functions $a_i$ equal to one on $K_i$ and
zero outside $V_i$. Restrict the given embedding of $U_i$ to
$\overline{V_i}$ and use the Tietze extension theorem on each
coordinate to extend this restriction to a continuous map $g_i$
on $X$.

Combine all the $a_i,g_i$ into a continuous map $F$ to a finite
product of real lines. Given an open neighbourhood $O$ of $x$,
choose $i$ with $x\in K_i$. Some open set $W$ in the target of
$g_i$ pulls back on $\overline{V_i}$ to $O\cap\overline{V_i}$.
The conditions $a_i\ne 0$ and $g_i\in W$ together give a
neighbourhood of $x$ inside $O$ coming from the target of $F$.
Thus $F$ induces the topology, and it is injective since $X$ is
$T_1$. $\blacksquare$
