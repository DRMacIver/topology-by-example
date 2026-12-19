---
name: First countability of the free abelian topological group
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.discrete, result.first-countable]
  - [~arg1.functionally-hausdorff, ~result.first-countable, arg1.discrete]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.discretenessCriteria
lean_proof: >-
  ⟨fun hd ↦ (TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).firstCountable_iff.mpr hd,
   fun _ ↦ (TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).firstCountable_iff.mp⟩
---
## Statement

If $X$ is [discrete](../properties/discrete.md), its
[free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$
is [first countable](../properties/first-countable.md). Conversely,
if $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md)
and $A(X)$ is first countable, then $X$ is discrete.

## Proof

In the discrete case $A(X)$ is [discrete](free-abelian-topological-group-discrete.md), so a singleton
gives a local base at each point. In the converse direction, for
nondiscrete $X$ the [unbounded evaluations](free-group-unbounded-neighbourhoods.md)
prevent a countable local base at the identity. $\blacksquare$
