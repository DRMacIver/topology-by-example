---
name: A countable power is KC iff the space has KC square
kind: transfer
operator: countable-power
clauses:
  - [~result.kc-space, arg1.kc-square]
  - [result.kc-space, ~arg1.kc-square]
status: lean
lean: TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare
lean_proof: '⟨TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.1, TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.2⟩'
---
## Statement

The countable power $X^{\mathbb{N}}$ is a [KC space](../properties/kc-space.md) if and only if $X$ has [KC square](../properties/kc-square.md).

## Proof

*If $X^{\mathbb{N}}$ is KC.* The map $e : X \times X \to X^{\mathbb{N}}$ defined by $e(x, y)_0 = x$ and $e(x, y)_n = y$ for $n \ge 1$ is continuous and injective. For any compact set $K \subseteq X \times X$, the image $e(K)$ is compact in $X^{\mathbb{N}}$, hence closed; therefore $K = e^{-1}(e(K))$ is closed in $X \times X$. Thus $X \times X$ is KC, so $X$ has KC square.

*If $X$ has KC square.* Let $K \subseteq X^{\mathbb{N}}$ be compact. For each $n \in \mathbb{N}$, the projection $K_n = \pi_n(K)$ is compact in $X$. Since $X$ has KC square, every compact subset of $X$ is closed and Hausdorff. Hence the product $\prod_{n \in \mathbb{N}} K_n$ is a closed Hausdorff subspace of $X^{\mathbb{N}}$ containing $K$. As a compact subset of a Hausdorff space, $K$ is closed in $\prod_{n \in \mathbb{N}} K_n$, and therefore closed in $X^{\mathbb{N}}$. $\blacksquare$
