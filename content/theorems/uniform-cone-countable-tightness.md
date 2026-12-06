---
name: Uniform-height cones over compact Hausdorff spaces and countable tightness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.compact, ~arg1.t2, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.compact, ~arg1.t2, ~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_countablyTight_iff
lean_proof: "⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.uniformCone_countablyTight_iff).mpr h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.uniformCone_countablyTight_iff).mp h3⟩"
---
## Statement

For a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space $X$, the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ has [countable tightness](../properties/countable-tightness.md) if and only if $X$ has countable tightness.

## Proof

The apex $v$ has a countable neighbourhood base, and the open cylinder $X \times (0, 1]$ is countably tight whenever $X$ is compact, Hausdorff, and countably tight. Conversely, $X \times \{1\}$ is a subspace of $C_u(X)$ homeomorphic to $X$. $\blacksquare$
