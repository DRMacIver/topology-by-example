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

*Reduction to a subbase.* Let $Z$ be a second countable space with a subbase whose members are countable unions of closed sets. Then every open set of $Z$ is such a union, so $Z$ is a $G_\delta$ space. Indeed, a finite intersection of countable unions of closed sets is a countable union of closed sets. So the members of the base given by the subbase have the property. Every open set of the second countable space $Z$ is the union of countably many members of this base.

The space $X^{\mathbb N}$ is [second countable](countable-power-second-countable.md). The sets $\pi_n^{-1}(U)$ with $U$ open in $X$ form a subbase. Since $U$ is a union of countably many closed sets, so is $\pi_n^{-1}(U)$. $\blacksquare$
