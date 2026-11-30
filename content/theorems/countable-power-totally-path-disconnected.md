---
name: A countable power is totally path disconnected iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: totally-path-disconnected
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [totally path disconnected](../properties/totally-path-disconnected.md) if and only if $X$ is totally path disconnected.

## Proof

*If $X$ is totally path disconnected.* Let $\gamma$ be a path in $X^{\mathbb{N}}$. Its composition with each projection $\pi_n$ is a path in $X$, so it is constant. So every coordinate of $\gamma(t)$ is independent of $t$, and $\gamma$ is constant.

*If $X^{\mathbb{N}}$ is totally path disconnected.* Let $\delta : X \to X^{\mathbb{N}}$ send a point to the constant sequence; it is continuous and injective. If $\gamma$ is a path in $X$, then $\delta \circ \gamma$ is a path in $X^{\mathbb{N}}$, so it is constant, and since $\delta$ is injective, $\gamma$ is constant. $\blacksquare$
