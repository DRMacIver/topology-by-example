---
name: 'A discrete sequence of sets whose open expansions always have a common point rules out finite covering dimension'
kind: general
concerns: {properties: [finite-dimensional, dim-at-most-one, countably-metacompact]}
status: lean
lean: TopologyByExample.Independence.InseparableSequence.not_finiteDimensional
---
## Statement

Let $(D_n)_{n\in\mathbb N}$ be a sequence of pairwise disjoint subsets
of a space $X$ such that $\bigcup_{n\in I}D_n$ is closed for every
$I\subseteq\mathbb N$. Suppose that $\bigcap_n U_n\ne\varnothing$
whenever the sets $U_n\supseteq D_n$ are open. Then $X$ is not
[finite-dimensional](../properties/finite-dimensional.md).

## Proof

Fix $m\ge2$. For $i<m$ put
$V_i=X\setminus\bigcup_{j<m,\,j\ne i}D_j$. These sets are open, and they cover $X$ because
the $D_j$ are pairwise disjoint. Let $(W_i)_{i<m}$ be an open shrinking
that covers $X$. For $i<m$ the set $D_i$ is disjoint from $V_j$ for
each $j\ne i$, so $D_i\subseteq W_i$. Put $W_i=X$ for $i\ge m$. By
assumption the sets $W_i$ have a common point, which lies in all $m$
members of the shrinking. Since $m$ was arbitrary, no bound on the
covering dimension holds. $\blacksquare$
