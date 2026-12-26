---
name: 'A cardinal bound for finite words'
kind: transfer
operator: short-words
rule: all-implies
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.ShortWord.cardinality
lean_proof: TopologyByExample.ShortWord.cardinality h1
---
## Statement

If $|X|\le\mathfrak c$, the
[space of finite words](../operators/short-words.md) $W(X)$ also has
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

At each fixed length there are at most $\mathfrak c$ words, and
there are only countably many lengths. $\blacksquare$
