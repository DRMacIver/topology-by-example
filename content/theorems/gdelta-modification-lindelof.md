---
name: Lindelöfness of the $G_\delta$ modification
kind: transfer
operator: gdelta-modification
clauses:
  - [~arg1.lindelof-gdelta-modification, result.lindelof]
  - [~result.lindelof, arg1.lindelof-gdelta-modification]
lean_proof: >-
  ⟨TopologyByExample.LindelofGDeltaModification.operator_iff.mpr,
  TopologyByExample.LindelofGDeltaModification.operator_iff.mp⟩
status: lean
lean: TopologyByExample.LindelofGDeltaModification.operator_iff
---
## Statement

The [$G_\delta$ modification](../operators/gdelta-modification.md) of $X$ is [Lindelöf](../properties/lindelof.md) if and only if $X$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

This is the definition. $\blacksquare$
