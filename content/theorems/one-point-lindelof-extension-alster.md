---
name: One-point Lindelöf extensions are Alster
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [result.alster]
lean_proof: >-
  TopologyByExample.LindelofExtension.alster
status: lean
lean: TopologyByExample.LindelofExtension.alster
---
## Statement

Every [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
is [Alster](../properties/alster.md).

## Proof

Each neighbourhood of the added point has countable complement.
Use the [single-point criterion](alster-cocountable-point.md). $\blacksquare$
