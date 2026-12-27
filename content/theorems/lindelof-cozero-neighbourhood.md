---
name: Cozero neighbourhoods of Lindelöf sets
kind: general
concerns: {properties: [lindelof, completely-regular]}
status: lean
lean: TopologyByExample.exists_cozero_of_lindelof
---
## Statement

Let $S$ be a [Lindelöf](../properties/lindelof.md) subspace of a
[completely regular](../properties/completely-regular.md) space $K$.
Every open set $U$ containing $S$ contains a cozero set $V$
with $S\subseteq V$. A cozero set is the set where a continuous
real-valued function is nonzero.

## Proof

For each $x\in S$ choose a continuous $u_x:K\to[0,1]$ taking value
one at $x$ and zero outside $U$. The sets where these functions
are positive cover $S$. Take a countable subcover and list its
functions as $u_n$, padding with zero functions if necessary.
Then $\sum_{n\ge 0}2^{-n}u_n$ is continuous by uniform convergence.
It is positive throughout $S$ and vanishes off $U$. $\blacksquare$
