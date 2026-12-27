---
name: Discreteness of the $G_\delta$ modification
kind: transfer
operator: gdelta-modification
clauses:
  - [~arg1.gdelta-points, result.discrete]
  - [~result.discrete, arg1.gdelta-points]
lean_proof: >-
  ⟨TopologyByExample.GDeltaModification.discrete_iff.mpr,
  TopologyByExample.GDeltaModification.discrete_iff.mp⟩
status: lean
lean: TopologyByExample.GDeltaModification.discrete_iff
---
## Statement

The [$G_\delta$ modification](../operators/gdelta-modification.md) of $X$ is [discrete](../properties/discrete.md)
if and only if $X$ has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

An open singleton must itself be a basic neighbourhood of its
point. Thus each singleton is open in $X_\delta$ exactly when
it is a $G_\delta$ set in $X$. $\blacksquare$
