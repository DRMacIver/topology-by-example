---
name: Symmetry properties of a disjoint sum of a nowhere locally compact and a locally compact space
kind: transfer
operator: sum
clauses:
- - ~arg1.separable
  - ~arg2.separable
  - ~arg1.nowhere-locally-compact
  - ~arg2.locally-compact
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.separable
  - ~arg2.separable
  - ~arg1.nowhere-locally-compact
  - ~arg2.locally-compact
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg1.nowhere-locally-compact
  - ~arg2.locally-compact
  - ~arg1.rigid
  - ~arg2.rigid
  - result.rigid
status: lean
lean: TopologyByExample.PolishSpaces.sum_cdh_iff_of_nowhereLocallyCompact_locallyCompact
lean_proof: ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_nowhereLocallyCompact_locallyCompact.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_nowhereLocallyCompact_locallyCompact.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_nowhereLocallyCompact_locallyCompact.2 ⟨h3, h4⟩⟩
---
## Statement

When $X$ is [nowhere locally compact](../properties/nowhere-locally-compact.md) and $Y$ is [locally compact](../properties/locally-compact.md), $X \sqcup Y$ is [rigid](../properties/rigid.md) if both summands are rigid, and for [separable](../properties/separable.md) $X, Y$ it is [countable dense homogeneous](../properties/countable-dense-homogeneous.md) only if both summands are.

## Proof

Symmetric form of the locally-compact and nowhere-locally-compact disjoint sum symmetry theorem. $\blacksquare$
