---
name: The Baire property of a private extension
kind: transfer
operator: private-extension
clauses:
  - [result.baire]
status: lean
lean: TopologyByExample.PrivateExtension.baireSpace
---
## Statement

The [private extension](../operators/private-extension.md) of every
topological space is [Baire](../properties/baire.md).

## Proof

Every nonempty open set contains a leaf. Every dense set contains
all the leaves since each leaf is isolated. In particular every
countable intersection of dense open sets is dense. $\blacksquare$
