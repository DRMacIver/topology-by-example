---
name: Cozero complements in almost P-spaces
kind: implication
hypotheses: [cozero-complemented, almost-p-space]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.AlmostPSpace.basicallyDisconnected
---
## Statement

Every [cozero complemented](../properties/cozero-complemented.md)
[almost P-space](../properties/almost-p-space.md) is
[basically disconnected](../properties/basically-disconnected.md).
In fact, all its cozero sets are clopen.

## Proof

Given a cozero set $U$, choose a disjoint cozero set $V$ with $U\cup V$
dense. Each of $X\setminus U$ and $X\setminus V$ is a continuous
preimage of $\{0\}$ in $\mathbb R$, hence a $G_\delta$. Their
intersection is a $G_\delta$ with empty interior, so it must be empty
by the almost P-space property. Thus $U=X\setminus V$ is closed as well
as open and equals its open closure. $\blacksquare$
