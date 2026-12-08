---
name: Symmetry properties of a disjoint sum of a discrete and a crowded space
kind: transfer
operator: sum
clauses:
- - ~arg1.separable
  - ~arg2.separable
  - ~arg1.discrete
  - arg2.has-isolated-point
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.separable
  - ~arg2.separable
  - ~arg1.discrete
  - arg2.has-isolated-point
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg1.discrete
  - arg2.has-isolated-point
  - ~arg1.rigid
  - ~arg2.rigid
  - result.rigid
- - ~arg1.has-isolated-point
  - arg2.discrete
  - ~result.homogeneous
- - arg1.discrete
  - ~arg2.has-isolated-point
  - ~result.homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.sum_cdh_iff_of_discrete_noIsolatedPoint
lean_proof: ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint Y)).imp id fun hY ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_discrete_noIsolatedPoint hY).1 h4).1, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint Y)).imp id fun hY ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_discrete_noIsolatedPoint hY).1 h4).2, fun h1 h2 h3 ↦ by let := h1; exact (Classical.em (TopologyByExample.HasIsolatedPoint Y)).imp id fun hY ↦ ((TopologyByExample.PolishSpaces.sum_rigid_iff_of_discrete_noIsolatedPoint hY).2 ⟨h2, h3⟩), fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_hasIsolatedPoint_not_discrete hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_discrete_hasIsolatedPoint hX h2⟩
---
## Statement

When $X$ is [discrete](../properties/discrete.md) and $Y$ has no [isolated point](../properties/has-isolated-point.md), every autohomeomorphism of $X \sqcup Y$ preserves both summands: hence $X \sqcup Y$ is [rigid](../properties/rigid.md) if both summands are rigid, and when $X, Y$ are [separable](../properties/separable.md), $X \sqcup Y$ is [countable dense homogeneous](../properties/countable-dense-homogeneous.md) only if both summands are. Moreover, whenever one summand has an isolated point and the other is not discrete, $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

Every autohomeomorphism maps the set of isolated points to itself; under the stated hypotheses this invariant set coincides with $X$, so every autohomeomorphism splits across the two summands. $\blacksquare$
