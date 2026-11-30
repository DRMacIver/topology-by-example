---
name: A countable power is T₁ iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.t1Space_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [T₁](../properties/t1.md) if and only if $X$ is T₁.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is T₁.* A point $x$ of $X^{\mathbb{N}}$ is the intersection of the closed sets $\pi_n^{-1}(\{x_n\})$, so $\{x\}$ is closed.

*If $X^{\mathbb{N}}$ is T₁.* The map $\delta : X \to X^{\mathbb{N}}$ sending a point to the constant sequence is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). So $X$ is T₁, by the theorem that [subspaces of T₁ spaces are T₁](subspace-t1.md). $\blacksquare$
