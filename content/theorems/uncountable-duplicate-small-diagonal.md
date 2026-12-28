---
name: Duplicates with uncountable fibres fail the small diagonal test
kind: transfer
operator: uncountable-duplicate
conditions: [arg1.nonempty]
clauses:
  - [~result.small-diagonal]
status: lean
lean: TopologyByExample.UncountableDuplicate.not_smallDiagonal
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of a nonempty space has no [small diagonal](../properties/small-diagonal.md).

## Proof

Fix an original point $x$. Every neighbourhood of $x$ contains all
but finitely many of its isolated copies. A small diagonal would
[make this set of copies countable](small-diagonal-cocountable-limits.md),
yet the copies are indexed by $\mathbb R$. $\blacksquare$
