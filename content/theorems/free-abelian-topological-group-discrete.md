---
name: Discreteness and metrizability of the free abelian topological group
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.discrete, result.discrete]
  - [~result.discrete, arg1.discrete]
  - [~arg1.discrete, result.metrizable]
  - [~result.metrizable, arg1.discrete]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.discretenessCriteria
lean_proof: >-
  ⟨(TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).discrete,
   (TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).discrete_iff.mp,
   (TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).metrizable_iff.mpr,
   (TopologyByExample.FreeAbelianTopGroup.discretenessCriteria X).metrizable_iff.mp⟩
---
## Statement

For every space $X$ the following are equivalent.

1. $X$ is [discrete](../properties/discrete.md).
2. The [free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$ is discrete.
3. $A(X)$ is [metrizable](../properties/metrizable.md).

## Proof

For discrete $X$ the discrete group topology makes the generator map
continuous, so it is the finest such group topology. Every discrete
space is [metrizable](discrete-implies-metrizable.md).

Suppose $A(X)$ is metrizable. The generator map is a continuous
injection, so $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md).
Indeed, two distinct generators can be separated by a continuous
function to $[0,1]$, which we can restrict along the generator map.
If $X$ were nondiscrete, [unbounded evaluations](free-group-unbounded-neighbourhoods.md)
would rule out first countability of $A(X)$, contradicting
metrizability. $\blacksquare$
