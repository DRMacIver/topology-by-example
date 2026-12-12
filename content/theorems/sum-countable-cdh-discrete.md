---
name: Countable summands of second-countable countable dense homogeneous spaces are discrete
kind: transfer
operator: sum
clauses:
  - [~arg1.second-countable, ~arg2.second-countable, ~result.countable-dense-homogeneous, ~arg1.countable, arg1.discrete]
  - [~arg1.second-countable, ~arg2.second-countable, ~result.countable-dense-homogeneous, ~arg2.countable, arg2.discrete]
lean_proof: "⟨fun _ _ _ ↦ (TopologyByExample.CdhOrbits.sum_discrete (Y := X) (Z := Y)).1, fun _ _ _ ↦ (TopologyByExample.CdhOrbits.sum_discrete (Y := X) (Z := Y)).2⟩"
status: lean
lean: TopologyByExample.CdhOrbits.sum_discrete
---
## Statement

Let $X$ and $Y$ be [second-countable](../properties/second-countable.md) spaces whose [disjoint sum](../operators/sum.md) is [countable dense homogeneous](../properties/countable-dense-homogeneous.md). Each [countable](../properties/countable.md) summand is [discrete](../properties/discrete.md).

## Proof

The sum is second-countable, and each summand is open. Apply the [countable open subspace theorem](cdh-countable-open-discrete.md). $\blacksquare$
