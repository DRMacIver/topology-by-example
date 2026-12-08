---
name: Symmetry properties of a disjoint sum of a nontrivial connected space and a totally disconnected space
kind: transfer
operator: sum
clauses:
- - ~arg1.separable
  - ~arg2.separable
  - ~arg1.connected
  - ~arg2.totally-disconnected
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.separable
  - ~arg2.separable
  - ~arg1.connected
  - ~arg2.totally-disconnected
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.totally-disconnected
  - ~arg1.rigid
  - ~arg2.rigid
  - result.rigid
- - ~arg1.connected
  - ~arg2.totally-disconnected
  - ~result.homogeneous
conditions:
- arg1.nontrivial
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected
lean_proof: ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_connected_nontrivial_totallyDisconnected.2 ⟨h3, h4⟩, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_connected_nontrivial_totallyDisconnected⟩
---
## Statement

When $X$ is [connected](../properties/connected.md) with at least two points and $Y$ is nonempty and [totally disconnected](../properties/totally-disconnected.md), every autohomeomorphism of $X \sqcup Y$ preserves both summands: thus $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md), is [rigid](../properties/rigid.md) if both summands are rigid, and for [separable](../properties/separable.md) $X, Y$ is [countable dense homogeneous](../properties/countable-dense-homogeneous.md) only if both summands are.

## Proof

The union of all nondegenerate connected components is invariant under every autohomeomorphism and equals the first summand $X$. $\blacksquare$
