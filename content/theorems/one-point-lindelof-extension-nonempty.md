---
name: 'A one-point Lindelöf extension is nonempty'
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~result.empty-space-property]
status: lean
lean: TopologyByExample.LindelofExtension.not_empty
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md) $L(X)$
is [nonempty](../properties/empty-space-property.md).

## Proof

The added point belongs to $L(X)$ even when $X$ is empty. $\blacksquare$
