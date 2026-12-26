---
name: 'The empty word is isolated'
kind: transfer
operator: short-words
clauses:
  - [result.has-isolated-point]
status: lean
lean: TopologyByExample.ShortWord.hasIsolatedPoint
---
## Statement

The empty word is an [isolated point](../properties/has-isolated-point.md)
of the [space of finite words](../operators/short-words.md) $W(X)$.

## Proof

The set of words of length zero is open and consists of the empty
word alone. $\blacksquare$
