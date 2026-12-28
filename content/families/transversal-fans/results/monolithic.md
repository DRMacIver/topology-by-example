---
name: 'Strong monotone monolithicity'
order: 17
when: [thin]
status: lean
lean: TopologyByExample.TransversalFans.Data.Thin.strong
---
## Statement

If distinct nodes have at most countably many common tips,
the fan is [strongly monotonically monolithic](../../../theorems/transversal-fan-networks.md).

## Proof

The space is [first countable](../values/first-countable.md)
and [$T_1$](../values/t1.md). Apply the
[external network construction](../../../theorems/transversal-fan-networks.md)
to its [standard basis](countable-incidence.md). $\blacksquare$
