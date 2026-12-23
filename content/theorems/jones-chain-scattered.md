---
name: Jones chains of scattered spaces
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.scatteredSpace
concerns:
  properties: [scattered]
---
## Statement

Let $Y$ be a [scattered](../properties/scattered.md) [T₁](../properties/t1.md) space with disjoint closed subsets $H$ and $K$. Then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is scattered.

## Proof

Let $S$ be a nonempty subset of the chain. We show that $S$ has an isolated point. The chain is T₁. So if $S$ consists of ends only, then it is finite and discrete.

*Suppose that $S$ contains a point $[n,y]$ with $y\notin H\cup K$.* The set $A$ of all $z\in Y\setminus(H\cup K)$ with $[n,z]\in S$ is nonempty. So there are $z\in A$ and an open set $V$ with $V\cap A=\{z\}$, and we may assume that $V$ misses $H\cup K$. Then $[n,V]$ is open and meets $S$ only in $[n,z]$.

*Suppose that all points of $S$ in levels are of the form $[m,z]$ with $z\in H\cup K$, and that there is such a point.* Then there is $n$ such that the levels $n$ and $n+1$ are glued along a set $G$, which is $H$ or $K$, and $[n,y]\in S$ for some $y\in G$. Let $L$ be the other one of the sets $H$ and $K$, and let $A$ be the nonempty set of all $z\in G$ with $[n,z]\in S$. There are $z\in A$ and an open set $V$ with $V\cap A=\{z\}$, and we may assume that $V$ misses $L$. The set $[n,V]\cup[n+1,V]$ is open. Let $s$ be a point of $S$ in this set. Then $s=[n,w]$ or $s=[n+1,w]$ with $w\in V\cap(H\cup K)\subseteq G$. So in both cases $s=[n,w]$ and $w\in V\cap A$, and hence $w=z$. So $[n,z]$ is isolated in $S$. $\blacksquare$
