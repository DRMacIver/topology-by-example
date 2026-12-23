---
name: Countable powers of second countable $G_\delta$ spaces
kind: transfer
operator: countable-power
clauses:
  - [~arg1.second-countable, ~arg1.gdelta-space, result.gdelta-space]
status: lean
lean: TopologyByExample.gDeltaSpace_pi_nat
lean_proof: "fun h k ↦ by let := h; let := k; exact TopologyByExample.gDeltaSpace_pi_nat"
---
## Statement

If $X$ is a [second countable](../properties/second-countable.md) [$G_\delta$ space](../properties/gdelta-space.md), then its [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is a $G_\delta$ space.

## Proof

By the [criterion for subbases](gdelta-space-subbase.md) it is enough to find a subbase whose members are countable unions of closed sets.

The space $X^{\mathbb N}$ is [second countable](countable-power-second-countable.md). The sets $\pi_n^{-1}(U)$ with $U$ open in $X$ form a subbase. Since $U$ is a union of countably many closed sets, so is $\pi_n^{-1}(U)$. $\blacksquare$
