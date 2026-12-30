---
name: 'The meagre sets are exactly the countable sets'
order: 1
status: lean
lean: TopologyByExample.BooleanSierpinski.example_meagre_iff
---
## Statement

A subset of $X$ is meagre if and only if it is countable.

## Proof

The [category calculation](../../../theorems/measure-traces-null.md)
identifies meagreness with ordinary nullity. The
[underlying set](../index.md) meets each null set countably,
and all countable sets of reals are null. $\blacksquare$
