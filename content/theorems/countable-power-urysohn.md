---
name: A countable power is Urysohn iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: urysohn
status: lean
lean: TopologyByExample.t25Space_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [Urysohn](../properties/urysohn.md) if and only if $X$ is Urysohn.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is Urysohn.* Let $x \ne y$ in $X^{\mathbb{N}}$, so $x_n \ne y_n$ for some $n$, and choose open sets $U \ni x_n$ and $V \ni y_n$ of $X$ with disjoint closures. Then $\pi_n^{-1}(U)$ and $\pi_n^{-1}(V)$ are open neighbourhoods of $x$ and $y$, with closures inside the disjoint closed sets $\pi_n^{-1}(\overline{U})$ and $\pi_n^{-1}(\overline{V})$.

*If $X^{\mathbb{N}}$ is Urysohn.* The map $\delta : X \to X^{\mathbb{N}}$ sending a point to the constant sequence is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). So $X$ is Urysohn, by the theorem that [subspaces of Urysohn spaces are Urysohn](subspace-urysohn.md). $\blacksquare$
