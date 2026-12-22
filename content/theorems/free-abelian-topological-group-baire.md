---
name: Baire category of the free abelian topological group
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.discrete, result.baire]
  - [~arg1.functionally-hausdorff, ~result.baire, arg1.discrete]
  - [~arg1.discrete, result.second-category]
  - [~arg1.functionally-hausdorff, ~result.second-category, arg1.discrete]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.discretenessCriteria
lean_proof: >-
  ⟨fun hd ↦ (TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).baire_iff.mpr hd,
   fun _ ↦ (TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).baire_iff.mp,
   fun hd ↦ (TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).secondCategory_iff.mpr hd,
   fun _ ↦ (TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).secondCategory_iff.mp⟩
---
## Statement

If $X$ is [discrete](../properties/discrete.md), its
[free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$
is a [Baire space](../properties/baire.md) of [second category](../properties/second-category.md).
If $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md)
and nondiscrete, then $A(X)$ is meagre and fails to be Baire.

## Proof

For discrete $X$ the group is [discrete](free-abelian-topological-group-discrete.md), so its only dense
open set is the whole group and its only nowhere dense subset is empty.
For nondiscrete functionally Hausdorff $X$, [unbounded evaluations](free-group-unbounded-neighbourhoods.md)
make the group meagre. A nonempty meagre space cannot be Baire, since
the complements of the closures of a countable cover by nowhere dense
sets are dense open sets with empty intersection. $\blacksquare$
