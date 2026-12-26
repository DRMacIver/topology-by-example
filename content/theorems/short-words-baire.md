---
name: 'The space of finite words is Baire'
kind: transfer
operator: short-words
clauses:
  - [result.baire]
status: lean
lean: TopologyByExample.ShortWord.baire
---
## Statement

The [space of finite words](../operators/short-words.md) $W(X)$ has
the [Baire property](../properties/baire.md).

## Proof

Each member of a sequence of dense open sets is nonempty, so contains
the [empty word](short-words-hyperconnected.md). Their intersection
is therefore dense. $\blacksquare$
