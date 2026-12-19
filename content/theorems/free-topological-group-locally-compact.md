---
name: Local compactness of the free topological group
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.discrete, result.locally-compact]
  - [~arg1.functionally-hausdorff, ~result.locally-compact, arg1.discrete]
  - [~arg1.functionally-hausdorff, arg1.discrete, result.nowhere-locally-compact]
  - [~arg1.discrete, ~result.nowhere-locally-compact]
status: lean
lean: TopologyByExample.FreeTopGroup.discretenessCriteria
lean_proof: >-
  ⟨fun hd ↦ (TopologyByExample.FreeTopGroup.discretenessCriteria X).locallyCompact_iff.mpr hd,
   fun _ ↦ (TopologyByExample.FreeTopGroup.discretenessCriteria X).locallyCompact_iff.mp,
   fun _ ↦ or_iff_not_imp_left.mpr (TopologyByExample.FreeTopGroup.discretenessCriteria X).nowhereLocallyCompact_iff.mpr,
   fun hd hn ↦ (TopologyByExample.FreeTopGroup.discretenessCriteria X).nowhereLocallyCompact_iff.mp hn hd⟩
---
## Statement

If $X$ is [discrete](../properties/discrete.md), its
[free topological group](../operators/free-topological-group.md) $F(X)$
is [locally compact](../properties/locally-compact.md) and has a point
with a compact neighbourhood. If $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md)
and nondiscrete, then $F(X)$ is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

For discrete $X$, the group is [discrete](free-topological-group-discrete.md). Every point,
in particular the identity, has a compact singleton neighbourhood.
In the second case [unbounded evaluations](free-group-unbounded-neighbourhoods.md)
force every compact set to have empty interior. $\blacksquare$
