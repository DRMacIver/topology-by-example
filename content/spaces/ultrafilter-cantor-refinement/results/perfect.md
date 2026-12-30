---
name: Perfect normality under CH
status: lean
lean: TopologyByExample.UltrafilterRows.perfectly_normal
axioms: [ch]
order: 50
---
## Statement

Under [CH](../../../axioms/ch.md) the refinement is
[perfectly normal](../../../properties/perfectly-normal.md).

## Proof

The [coordinate map](../submetrizable.md) has
[countable closure differences](closures.md).
It is a continuous injection into a second-countable space, so the
refinement is $T_1$. Both spaces are zero-dimensional, so the
[perfect normality theorem](../../../theorems/countable-closure-difference-perfect.md)
applies. $\blacksquare$
