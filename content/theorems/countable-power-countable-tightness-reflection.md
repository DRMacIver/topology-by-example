---
name: Countable tightness reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.countable-tightness
  - arg1.countable-tightness
status: lean
lean: TopologyByExample.Factors.Power.tightness
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.tightness
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ has [countable tightness](../properties/countable-tightness.md), then $X$ has countable tightness.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. For $A\subseteq X$ and $x\in\overline A$, take a countable subset of $A$ whose ambient closure contains $x$. Its closure in $X$ still contains $x$. $\blacksquare$
