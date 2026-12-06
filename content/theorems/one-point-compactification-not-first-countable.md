---
name: One-point compactification of a non-Lindelöf T1 space is not first countable
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t1, arg1.lindelof, ~result.first-countable]
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof
lean_proof: "fun _ hfc ↦ by_contra fun hnl ↦ TopologyByExample.CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof hnl hfc"
---
## Statement

If $X$ is [$T_1$](../properties/t1.md) and not [Lindelöf](../properties/lindelof.md), then its [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$ is not [first countable](../properties/first-countable.md).

## Proof

A countable neighbourhood basis at the point at infinity expresses $X$ as a countable union of compact subsets, so $X$ is $\sigma$-compact and hence Lindelöf. $\blacksquare$
