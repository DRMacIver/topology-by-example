---
name: A separable Jones chain gives a countable set that is dense off the glued sets
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.exists_countable_of_separableSpace
---
## Statement

Let $Y$ be a space and let $H,K\subseteq Y$ be disjoint closed sets. If the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ is [separable](../properties/separable.md), then there is a countable set $D\subseteq Y$ with $Y\setminus(H\cup K)\subseteq\overline D$.

## Proof

Let $E$ be a countable dense subset of $J(Y,H,K)$ and let $D=\{y\in Y:[0,y]\in E\}$. It is countable. Let $y\in Y\setminus(H\cup K)$, and let $V$ be an open neighbourhood of $y$ in $Y$. The set $[0,V\setminus(H\cup K)]$ is open and not empty, so it contains a point of $E$. This point is $[0,d]$ with $d\in D\cap V$. $\blacksquare$

The upper half contains level $0$, and the set $[0,V\setminus(H\cup K)]$ is open in it. So the same conclusion holds if the upper half is separable.
