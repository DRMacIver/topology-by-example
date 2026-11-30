---
name: A countable power is regular iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: regular
status: lean
lean: TopologyByExample.regularSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [regular](../properties/regular.md) if and only if $X$ is regular.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is regular.* We use the [equivalent form](../properties/regular.md) of regularity: every neighbourhood of a point contains a closed neighbourhood of it. Let $W$ be a neighbourhood of $x$; it contains a basic open set $\prod_n U_n \ni x$ with $U_n = X$ for all $n > m$. For $n \le m$ choose a closed neighbourhood $C_n \subseteq U_n$ of $x_n$. Then $\bigcap_{n \le m} \pi_n^{-1}(C_n)$ is a closed neighbourhood of $x$ contained in $W$.

*If $X^{\mathbb{N}}$ is regular.* The map $\delta : X \to X^{\mathbb{N}}$ sending a point to the constant sequence is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). So $X$ is regular, by the theorem that [subspaces of regular spaces are regular](subspace-regular.md). $\blacksquare$
