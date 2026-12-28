---
name: 'Point-finite neighbourhood assignments give the $\Delta$ property'
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.of_pointFinite_assignment
---
## Statement

Suppose each $x\in X$ has an open neighbourhood $U_x$ so that each point
belongs to $U_x$ for only finitely many indices $x$. Then $X$ is a
[$\Delta$-space](../properties/delta-set-space.md).

## Proof

Given decreasing sets $H_n$ with empty intersection, put
$V_n=\bigcup_{x\in H_n}U_x$. These open sets contain the respective $H_n$.
For every $y$ the finite set $\{x:y\in U_x\}$ misses $H_n$ for all large
$n$, so $y$ eventually lies outside $V_n$. $\blacksquare$
