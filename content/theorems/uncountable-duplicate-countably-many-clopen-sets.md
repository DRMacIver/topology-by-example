---
name: Clopen sets in nonempty duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
conditions: [arg1.nonempty]
clauses:
  - [~result.countably-many-clopen-sets]
status: lean
lean: TopologyByExample.UncountableDuplicate.not_countablyManyClopenSets
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of a nonempty space has uncountably many
[clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

Fix $x$ in the original space. For different $r\in\mathbb R$ the
singletons $\{d(x,r)\}$ are distinct clopen sets. $\blacksquare$
