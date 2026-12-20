---
name: Baire category of the free topological group
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.discrete, result.baire]
  - [~arg1.functionally-hausdorff, ~result.baire, arg1.discrete]
  - [~arg1.discrete, result.second-category]
  - [~arg1.functionally-hausdorff, ~result.second-category, arg1.discrete]
status: lean
lean: TopologyByExample.FreeTopGroup.discretenessCriteria
lean_proof: >-
  ⟨fun hd ↦ (TopologyByExample.FreeTopGroup.discretenessCriteria X).baire_iff.mpr hd,
   fun _ ↦ (TopologyByExample.FreeTopGroup.discretenessCriteria X).baire_iff.mp,
   fun hd ↦ (TopologyByExample.FreeTopGroup.discretenessCriteria X).secondCategory_iff.mpr hd,
   fun _ ↦ (TopologyByExample.FreeTopGroup.discretenessCriteria X).secondCategory_iff.mp⟩
---
## Statement

If $X$ is [discrete](../properties/discrete.md), its
[free topological group](../operators/free-topological-group.md) $F(X)$
is a [Baire space](../properties/baire.md) of [second category](../properties/second-category.md).
If $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md)
and nondiscrete, then $F(X)$ is meagre and fails to be Baire.

## Proof

For discrete $X$ the group is [discrete](free-topological-group-discrete.md), so its only dense
open set is the whole group and its only nowhere dense subset is empty.
For nondiscrete functionally Hausdorff $X$, [unbounded evaluations](free-group-unbounded-neighbourhoods.md)
make the group meagre. A nonempty meagre space cannot be Baire, since
the complements of the closures of a countable cover by nowhere dense
sets are dense open sets with empty intersection. $\blacksquare$
