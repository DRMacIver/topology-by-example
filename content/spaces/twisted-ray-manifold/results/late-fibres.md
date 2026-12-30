---
name: The ray fibres seen by a path
status: lean
lean: TopologyByExample.ChartDiagonal.Ray.late_fibres
order: 6
---
## Statement

For fixed $k$, the nonsingleton fibres of the
[observation $P_k$](closure.md) are precisely
$S_i=R_{a_i}\times\mathbb R$ for $i>k$. Each path meets at most
countably many of them. Each closed set contains or misses each
sufficiently late $S_i$.

## Proof

At a point in the chart over $U_k$ the third coordinate is less
than $1$, and the observation [recovers the point](closure.md).
Outside that chart $P_k$ takes the value $(a_i,1,1,0)$ on $S_i$.
These values are distinct and each $S_i$ contains a whole line.

A path has compact image, so it lies in [one chart](lindelof-maps.md),
say over $U_j$. It can only meet fibres with $i\le j$.

Given a closed set $F$, take $j\ge k$ with
$F=P_j^{-1}(\overline{P_j(F)})$ by the [closure test](closure.md).
For $i>j$ the observation $P_j$ is constant on $S_i$, as required.
The filter of final segments and their supersets is proper and
closed under countable intersections since every countable subset
of $\omega_1$ is bounded. $\blacksquare$
