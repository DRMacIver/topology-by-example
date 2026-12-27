---
name: 'Compact one-point Lindelöf extensions of countably compact spaces'
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~arg1.countably-compact, result.compact]
status: lean
lean: TopologyByExample.LindelofExtension.compact
lean_proof: fun _ ↦ TopologyByExample.LindelofExtension.compact
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
of a [countably compact](../properties/countably-compact.md) space $X$ is
[compact](../properties/compact.md).

## Proof

Every countable closed subset of $X$ is countably compact, since it is
closed. Every open cover of it has a countable subcover by choosing one
member for each point. This subcover has a finite subcover. Apply the
[compactness test](one-point-lindelof-extension-compact-criterion.md). $\blacksquare$
