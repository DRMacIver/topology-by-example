---
name: Closed families forcing unbounded covering multiplicity
kind: general
concerns: {properties: [finite-dimensional, normal]}
status: lean
lean: TopologyByExample.SpreadClosure.not_finiteDimensional
---
## Statement

Let $(H_i)_{i\in\mathbb N}$ be pairwise disjoint closed sets in $X$.
Suppose that for every $m$, whenever $V_i$ is an open neighbourhood
of $H_i$ for each $i<m$, the $V_i$ have a common point.
Then $X$ is not [finite-dimensional](../properties/finite-dimensional.md).

## Proof

Given a proposed dimension bound $n$, take $m=n+2$ and form the open
cover
$$U_i=X\setminus\bigcup_{j<m,\ j\ne i}H_j,\qquad i<m.$$
Each point of $H_i$ lies only in $U_i$, so an open shrinking
$(V_i)_{i<m}$ which still covers $X$ satisfies $H_i\subseteq V_i$.
A common point of the $V_i$ then belongs to $n+2$ members of the
shrinking. $\blacksquare$
