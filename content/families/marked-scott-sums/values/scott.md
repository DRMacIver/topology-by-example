---
property: scott
value: true
status: lean
lean: TopologyByExample.MarkedScottSum.scott
references:
  - source: xu-zhao-2020-well-filtered-sober-problems
    locator: 'Theorem 6.7'
    note: 'Coincidence of the two topologies on the Smyth summand.'
---
The specialisation order of $P_A$ is reverse inclusion. Indeed Scott open
sets are upper sets and each principal lower set is closed, since the
supremum of a directed family bounded above by $S$ is still bounded
above by $S$ whenever it exists. Thus $P_A$ has the Scott topology of
its own specialisation order.

The subspace $A$ of Cantor space is metrizable, so
[its Smyth powerdomain is Scott-topologised](../../../theorems/smyth-powerdomain-scott.md).
The conclusion follows by the [sum theorem](../../../theorems/sum-scott.md).
$\blacksquare$
