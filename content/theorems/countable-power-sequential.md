---
name: If a countable power is sequential, so is the space
kind: transfer
operator: countable-power
clauses:
  - [~result.sequential, arg1.sequential]
status: lean
lean: TopologyByExample.CorePowerTransfers.sequentialSpace_of_pi_nat
lean_proof: 'fun h ↦ @TopologyByExample.CorePowerTransfers.sequentialSpace_of_pi_nat X _ h'
---
## Statement

If $X^{\mathbb{N}}$ is [sequential](../properties/sequential.md), then $X$ is sequential.

## Proof

Let $\delta : X \to X^{\mathbb{N}}$ be the diagonal map $x \mapsto (x, x, \dots)$ and $\pi_0 : X^{\mathbb{N}} \to X$ the zeroth projection; both are continuous and $\pi_0 \circ \delta = \mathrm{id}_X$. Suppose $A \subseteq X$ is sequentially closed. If $(y_n)$ is a sequence in $\pi_0^{-1}(A)$ converging to $y \in X^{\mathbb{N}}$, then $(\pi_0(y_n))$ is a sequence in $A$ converging to $\pi_0(y)$, so $\pi_0(y) \in A$ and $y \in \pi_0^{-1}(A)$. Thus $\pi_0^{-1}(A)$ is sequentially closed in $X^{\mathbb{N}}$, hence closed because $X^{\mathbb{N}}$ is sequential. Since $A = \delta^{-1}(\pi_0^{-1}(A))$ and $\delta$ is continuous, $A$ is closed in $X$. $\blacksquare$
