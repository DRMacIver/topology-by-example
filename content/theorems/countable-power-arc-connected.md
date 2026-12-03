---
name: Countable powers of arc connected spaces are arc connected
kind: transfer
operator: countable-power
rule: all-implies
property: arc-connected
status: lean
lean: instance
---
## Statement

The countable power $X^{\mathbb{N}}$ of an [arc connected](../properties/arc-connected.md) space $X$ is arc connected.

## Proof

Let $y, z \in X^{\mathbb{N}}$ be distinct, and choose a coordinate $m \in \mathbb{N}$ with $y_m \ne z_m$. Because $X$ is arc connected, there is an injective path $\gamma_m : I \to X$ from $y_m$ to $z_m$. For every other coordinate $n \ne m$, choose a path $\gamma_n : I \to X$ from $y_n$ to $z_n$, taking the constant path when $y_n = z_n$. The map $t \mapsto (\gamma_n(t))_{n \in \mathbb{N}}$ is continuous in the product topology, joins $y$ to $z$, and is injective because its $m$-th coordinate $\gamma_m$ is injective. $\blacksquare$
