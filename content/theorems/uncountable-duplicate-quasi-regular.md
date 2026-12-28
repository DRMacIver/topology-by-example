---
name: Quasi-regularity of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [result.quasi-regular]
status: lean
lean: TopologyByExample.UncountableDuplicate.quasiRegular
---
## Statement

Every [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
is [quasi-regular](../properties/quasi-regular.md).

## Proof

The leaves are [dense](uncountable-duplicate-dense-isolated-points.md),
so each nonempty open set contains a leaf. Its singleton is both open
and closed, giving a nonempty open set whose closure is contained in
the given set. $\blacksquare$
