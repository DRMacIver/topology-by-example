---
value: false
status: lean
lean: TopologyByExample.OrdinalTipTree.not_contractible
---
## Proof

The height map takes values in the unit interval. Its top fibre is
the [totally disconnected space of tips](results/closed-tips.md)
and all lower fibres are [finite and discrete](has-countable-dispersion-set.md).
Since the tree is [strongly KC](strongly-kc.md), it has unique
sequential limits. The
[metric projection obstruction](../../theorems/ordinal-injections-metric-projection.md)
shows that the inclusion of the tips cannot be null-homotopic.
Any contraction of the tree would contract that inclusion. $\blacksquare$
