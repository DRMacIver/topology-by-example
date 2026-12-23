---
name: Private sequence extensions are Baire
kind: transfer
operator: finite-leaf-extension
clauses:
  - [result.baire]
status: lean
lean: TopologyByExample.FiniteLeafExtension.baireSpace
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of every topological space is [Baire](../properties/baire.md).

## Proof

Every nonempty open set contains an added point, since a neighbourhood of $x$ contains all but finitely many of the
points $d(x,n)$. The added points are isolated, so every dense set contains all of them. Hence every countable
intersection of dense open sets is dense. $\blacksquare$
