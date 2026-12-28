---
name: The countable chain condition fails in nonempty duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
conditions: [arg1.nonempty]
clauses:
  - [~result.countable-chain-condition]
status: lean
lean: TopologyByExample.UncountableDuplicate.not_ccc
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of a nonempty space fails the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Fix $x$ in the original space. The singletons $\{d(x,r)\}$,
$r\in\mathbb R$, form an uncountable pairwise disjoint family
of nonempty open sets. $\blacksquare$
