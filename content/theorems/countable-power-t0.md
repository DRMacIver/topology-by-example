---
name: A countable power is T₀ iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.t0Space_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is T₀.* Let $x \ne y$ in $X^{\mathbb{N}}$. Then $x_n \ne y_n$ for some $n$, some open set $U$ of $X$ contains exactly one of $x_n$ and $y_n$, and $\pi_n^{-1}(U)$ contains exactly one of $x$ and $y$.

*If $X^{\mathbb{N}}$ is T₀.* The map $\delta : X \to X^{\mathbb{N}}$ sending a point to the constant sequence is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). So $X$ is T₀, by the theorem that [subspaces of T₀ spaces are T₀](subspace-t0.md). $\blacksquare$
