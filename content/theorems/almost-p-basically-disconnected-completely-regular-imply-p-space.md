---
name: Recognising P-spaces by basic disconnectedness
kind: implication
hypotheses: [almost-p-space, basically-disconnected, completely-regular]
conclusion: p-space
status: lean
lean: TopologyByExample.AlmostPSpace.pSpace
---
## Statement

A [completely regular](../properties/completely-regular.md)
[basically disconnected](../properties/basically-disconnected.md)
[almost P-space](../properties/almost-p-space.md) is a
[P-space](../properties/p-space.md).

## Proof

Cozero sets form a base by complete regularity, and they are
[clopen](basically-disconnected-almost-p-space-closed-cozero.md).
Let $x\in\bigcap_n U_n$ with each $U_n$ open. Choose a clopen
$V_n$ with $x\in V_n\subseteq U_n$.

The complement of $\bigcap_n V_n$ is a cozero set. Indeed, it is
the set where the uniformly convergent sum
$\sum_{n\ge 0}2^{-n-1}\mathbf 1_{X\setminus V_n}$ is positive.
This complement is therefore closed, so $\bigcap_n V_n$ is an
open neighbourhood of $x$ inside $\bigcap_n U_n$. $\blacksquare$
