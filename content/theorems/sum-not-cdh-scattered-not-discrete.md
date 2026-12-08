---
name: Disjoint sums with a non-discrete scattered summand are not countable dense homogeneous
kind: transfer
operator: sum
clauses:
  - [~arg1.second-countable, ~arg2.second-countable, ~arg1.scattered, arg1.discrete, ~result.countable-dense-homogeneous]
  - [~arg1.second-countable, ~arg2.second-countable, ~arg2.scattered, arg2.discrete, ~result.countable-dense-homogeneous]
status: lean
lean: TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_left
lean_proof: "⟨fun h1 h2 hsc hcdh ↦ by let := h1; let := h2; let := hsc; exact Classical.byContradiction fun hnd ↦ TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_left (X := X) (Y := Y) hnd hcdh, fun h1 h2 hsc hcdh ↦ by let := h1; let := h2; let := hsc; exact Classical.byContradiction fun hnd ↦ TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_right (X := X) (Y := Y) hnd hcdh⟩"
---
## Statement

If $X$ and $Y$ are [second-countable](../properties/second-countable.md) and either summand is [scattered](../properties/scattered.md) and not [discrete](../properties/discrete.md), then their [disjoint sum](../operators/sum.md) $X \sqcup Y$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

In any second-countable countable dense homogeneous space, the set of isolated points is closed; a non-discrete scattered summand has dense isolated points with a non-isolated limit point. $\blacksquare$
