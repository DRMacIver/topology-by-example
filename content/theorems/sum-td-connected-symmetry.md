---
name: Symmetry properties of a disjoint sum of a totally disconnected and a nontrivial connected space
kind: transfer
operator: sum
clauses:
- - ~arg1.separable
  - ~arg2.separable
  - ~arg1.totally-disconnected
  - ~arg2.connected
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.separable
  - ~arg2.separable
  - ~arg1.totally-disconnected
  - ~arg2.connected
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg1.totally-disconnected
  - ~arg2.connected
  - ~arg1.rigid
  - ~arg2.rigid
  - result.rigid
- - ~arg1.totally-disconnected
  - ~arg2.connected
  - ~result.homogeneous
conditions:
- arg1.nonempty
- arg2.nontrivial
status: lean
lean: TopologyByExample.PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial
lean_proof: ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_totallyDisconnected_connected_nontrivial.2 ⟨h3, h4⟩, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_totallyDisconnected_connected_nontrivial⟩
---
## Statement

When $X$ is nonempty and [totally disconnected](../properties/totally-disconnected.md) and $Y$ is [connected](../properties/connected.md) with at least two points, $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md), is [rigid](../properties/rigid.md) if both summands are rigid, and for [separable](../properties/separable.md) $X, Y$ is [countable dense homogeneous](../properties/countable-dense-homogeneous.md) only if both summands are.

## Proof

Symmetric form of the connected-and-totally-disconnected disjoint sum symmetry theorem. $\blacksquare$
