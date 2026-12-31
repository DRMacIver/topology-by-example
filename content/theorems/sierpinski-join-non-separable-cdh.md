---
name: A Sierpiński join with a non-separable lower summand is countable dense homogeneous
kind: transfer
operator: sierpinski-join
clauses:
- - arg2.separable
  - result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_cdh_of_not_separable_right
lean_proof: "Or.elim (Classical.em (TopologicalSpace.SeparableSpace Y)) Or.inl fun h ↦ Or.inr (TopologyByExample.HomeoGroups.sierpinskiJoin_cdh_of_not_separable_right h)"
---
## Statement

If $Y$ is not [separable](../properties/separable.md), then $X \triangleleft Y$ is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Since [separability of $X \triangleleft Y$ would pass to $Y$](sierpinski-join-separable-reflects.md), the space $X \triangleleft Y$ has no countable dense subset, so the condition for countable dense homogeneity holds vacuously. $\blacksquare$
