---
name: Density of the isolated points in a duplicate with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [result.dense-isolated-points]
status: lean
lean: TopologyByExample.UncountableDuplicate.denseIsolated
---
## Statement

Every [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
has a [dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

The leaves are isolated. Each neighbourhood of $i(x)$ contains
all but finitely many leaves over $x$, so the leaves are dense. $\blacksquare$
