---
name: Symmetry properties of a disjoint sum of a crowded and a discrete space
kind: transfer
operator: sum
clauses:
- - ~arg1.separable
  - ~arg2.separable
  - arg1.has-isolated-point
  - ~arg2.discrete
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.separable
  - ~arg2.separable
  - arg1.has-isolated-point
  - ~arg2.discrete
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - arg1.has-isolated-point
  - ~arg2.discrete
  - ~arg1.rigid
  - ~arg2.rigid
  - result.rigid
status: lean
lean: TopologyByExample.PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete
lean_proof: ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete hX).1 h4).1, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete hX).1 h4).2, fun h1 h2 h3 ↦ by let := h1; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ ((TopologyByExample.PolishSpaces.sum_rigid_iff_of_noIsolatedPoint_discrete hX).2 ⟨h2, h3⟩)⟩
---
## Statement

When $X$ has no [isolated point](../properties/has-isolated-point.md) and $Y$ is [discrete](../properties/discrete.md), $X \sqcup Y$ is [rigid](../properties/rigid.md) if both summands are rigid, and for [separable](../properties/separable.md) $X, Y$ it is [countable dense homogeneous](../properties/countable-dense-homogeneous.md) only if both summands are.

## Proof

Symmetric form of the discrete-and-crowded disjoint sum symmetry theorem under swapping the two summands. $\blacksquare$
