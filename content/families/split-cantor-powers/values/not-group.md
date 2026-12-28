---
property: admits-topological-group-structure
value: false
status: lean
lean: TopologyByExample.MartinPower.split_no_group
lean_proof: 'TopologyByExample.MartinPower.split_no_group A I'
---
If $X^I$ admitted such a structure, the coordinate projection
would exhibit $X$ as an open continuous image of a
[compact](compact.md) topological group. The factor is
[separable](../results/separability.md),
[Hausdorff](t2.md) and [first countable](first-countable.md).
A countable dense set therefore consists of $G_\delta$ points.
The [open image criterion](../../../theorems/compact-group-open-image-countable.md)
would give a countable base for $X$, contradicting its
[uncountable weight](../results/weight.md). $\blacksquare$
