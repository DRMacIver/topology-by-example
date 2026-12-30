---
name: Cozero complements in almost P-spaces
kind: implication
hypotheses: [almost-p-space, cozero-complemented]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.AlmostPSpace.basicallyDisconnected
---
## Statement

Every [cozero complemented](../properties/cozero-complemented.md)
[almost P-space](../properties/almost-p-space.md) is
[basically disconnected](../properties/basically-disconnected.md).

## Proof

Given a cozero set $U$, choose a disjoint cozero set $V$ with
$U\cup V$ dense. Its complement is an intersection of two zero sets,
hence a $G_\delta$. It has empty interior, so it must be empty.
Thus $U$ is the complement of $V$ and is closed. Its closure is
$U$ itself, which is open. $\blacksquare$
