---
name: A countable power is R₀ iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: r0
status: lean
lean: TopologyByExample.r0Space_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [R₀](../properties/r0.md) if and only if $X$ is R₀.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is R₀.* Let $x \in \overline{\{y\}}$ in $X^{\mathbb{N}}$. Since the projections are continuous, $x_n \in \overline{\{y_n\}}$ for every $n$, so $y_n \in \overline{\{x_n\}}$. A basic open set $\prod_n U_n$ containing $y$ has $y_n \in U_n$, hence $x_n \in U_n$, for every $n$, so it contains $x$. Hence $y \in \overline{\{x\}}$.

*If $X^{\mathbb{N}}$ is R₀.* The map $\delta : X \to X^{\mathbb{N}}$ sending a point to the constant sequence is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). So $X$ is R₀, by the theorem that [subspaces of R₀ spaces are R₀](subspace-r0.md). $\blacksquare$
