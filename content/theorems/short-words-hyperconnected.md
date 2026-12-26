---
name: 'Hyperconnectedness of the space of finite words'
kind: transfer
operator: short-words
clauses:
  - [result.hyperconnected]
status: lean
lean: TopologyByExample.ShortWord.hyperconnected
---
## Statement

The [space of finite words](../operators/short-words.md) $W(X)$ is
[hyperconnected](../properties/hyperconnected.md).

## Proof

Every nonempty open set contains the empty word, since its support
is contained in the support of every word of positive length.
Thus any two nonempty open sets meet. $\blacksquare$
