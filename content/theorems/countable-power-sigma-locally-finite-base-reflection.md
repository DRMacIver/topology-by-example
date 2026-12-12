---
name: σ-locally finite bases reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.sigma-locally-finite-base
  - arg1.sigma-locally-finite-base
status: lean
lean: TopologyByExample.Factors.Power.sigmaBasis
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.sigmaBasis
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ has [a σ-locally finite base](../properties/sigma-locally-finite-base.md), then $X$ has a σ-locally finite base.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. Take traces of all basic open sets, retaining their countably many layers. These traces form a basis. A neighbourhood meeting only finitely many members of a layer restricts to one meeting only finitely many traces in that layer. $\blacksquare$
