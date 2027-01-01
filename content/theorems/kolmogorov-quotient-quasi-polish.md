---
name: Quasi-Polishness of the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.second-countable, ~arg1.convergently-strongly-choquet, result.quasi-polish]
  - [~result.quasi-polish, arg1.second-countable]
  - [~result.quasi-polish, arg1.convergently-strongly-choquet]
status: lean
lean: TopologyByExample.QuasiPolishSpace.quotient_iff
lean_proof: '⟨fun h k ↦ TopologyByExample.QuasiPolishSpace.quotient_iff.mpr ⟨h, k⟩, fun h ↦ (TopologyByExample.QuasiPolishSpace.quotient_iff.mp h).1, fun h ↦ (TopologyByExample.QuasiPolishSpace.quotient_iff.mp h).2⟩'
---
## Statement

The Kolmogorov quotient of $X$ is quasi-Polish if and only if $X$ is
second countable and convergently strongly Choquet.

## Proof

Both [second countability](kolmogorov-quotient-second-countable.md)
and [convergent play](kolmogorov-quotient-convergently-strongly-choquet.md)
are preserved and reflected. The quotient is [$T_0$](kolmogorov-quotient-t0.md),
so the [game characterisation](second-countable-t0-convergently-strongly-choquet-implies-quasi-polish.md)
applies. $\blacksquare$
