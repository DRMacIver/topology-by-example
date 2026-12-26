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

The space is [hyperconnected](short-words-hyperconnected.md) and the
empty word is [isolated](short-words-isolated.md). Hence it is
[Baire](hyperconnected-isolated-point-implies-baire.md). $\blacksquare$
