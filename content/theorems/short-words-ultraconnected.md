---
name: 'Ultraconnectedness by concatenation'
kind: transfer
operator: short-words
clauses:
  - [result.ultraconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ShortWord.ultraconnected
---
## Statement

For a nonempty alphabet $X$, the
[space of finite words](../operators/short-words.md) $W(X)$ is
[ultraconnected](../properties/ultraconnected.md).

## Proof

Given words $u,v$, concatenate them and add one more letter of $X$.
Every neighbourhood of this longer word contains both $u$ and $v$.
It follows that the longer word lies in both point closures.
$\blacksquare$
