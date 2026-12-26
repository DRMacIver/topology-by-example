---
name: Cofinite row extensions are quasi-regular
kind: transfer
operator: cofinite-row
clauses:
  - [result.quasi-regular]
status: lean
lean: TopologyByExample.CofiniteRow.quasiRegular
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of any space is
[quasi-regular](../properties/quasi-regular.md).

## Proof

Each added singleton is open and closed.
Every neighbourhood of an original point contains all but finitely many of the added points,
so the added points form a dense set.
The [clopen singleton criterion](dense-clopen-singletons-imply-quasi-regular.md) applies. $\blacksquare$
