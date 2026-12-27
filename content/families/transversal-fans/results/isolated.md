---
name: 'A lower bound on the number of isolated points'
order: 20
when: [thin]
status: lean
lean: TopologyByExample.TransversalFans.Data.Thin.many_isolated
---
## Statement

Suppose distinct nodes have at most countably many common
tips. If the fan has no point-countable basis, it has more
than $\aleph_1$ isolated points.

## Proof

The fan is [first countable](../values/first-countable.md)
and [$T_1$](../values/t1.md). Its [standard basis](countable-incidence.md)
has countable incidence at pairs of points. With at most
$\aleph_1$ isolated points,
[deleting one point per basis element](../../../theorems/transversal-fan-small.md)
would give a point-countable basis. $\blacksquare$
