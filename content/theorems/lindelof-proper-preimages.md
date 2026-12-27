---
name: Proper preimages of Lindelöf spaces
kind: general
concerns: {properties: [lindelof]}
status: lean
lean: TopologyByExample.lindelofSpace_of_proper
---
## Statement

If $f:X\to Y$ is continuous and closed with compact fibres and
$Y$ is [Lindelöf](../properties/lindelof.md), then $X$ is Lindelöf.

## Proof

Given an open cover of $X$, for each $y\in Y$ choose finitely many
members covering $f^{-1}[\{y\}]$. Let $U_y$ be their union. The sets
$Y\setminus f[X\setminus U_y]$ are open neighbourhoods of the corresponding
points $y$ and have preimages contained in $U_y$. A countable subcover of
$Y$ gives countably many of the original sets covering $X$. $\blacksquare$
