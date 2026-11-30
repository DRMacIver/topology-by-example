---
name: A countable power is totally disconnected iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: totally-disconnected
status: lean
lean: TopologyByExample.totallyDisconnectedSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [totally disconnected](../properties/totally-disconnected.md)
if and only if $X$ is totally disconnected.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is totally disconnected.* Let $A \subseteq X^{\mathbb{N}}$ be connected.
Each $\pi_n(A)$ is connected, being a continuous image, so it has at most one
point. So any two points of $A$ agree in every coordinate, and $A$ has at most one
point.

*If $X^{\mathbb{N}}$ is totally disconnected.* The map $\delta$ sending a point to
the constant sequence is an
[embedding of $X$ in $X^{\mathbb{N}}$](countable-power-diagonal-embedding.md). If
$A \subseteq X$ is connected, then $\delta(A)$ is connected, so it has at most one
point, and so does $A$, since $\delta$ is injective. $\blacksquare$
