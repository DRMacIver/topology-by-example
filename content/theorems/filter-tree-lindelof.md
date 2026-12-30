---
name: A Lindelöf test for filter trees
kind: general
concerns: {properties: [lindelof, strategically-rothberger]}
status: lean
lean: TopologyByExample.FilterTree.lindelof_iff
---
## Statement

A [filter tree](filter-tree-monotonically-normal.md) is
[Lindelöf](../properties/lindelof.md) if and only if each filter
member has countable complement.

## Proof

Given $A\in\mathcal F$, cover the tree by $B(\varnothing,A)$ and
the child cones at the root with labels outside $A$. Here
$\varnothing$ denotes the empty word. Each of these disjoint cones
is indispensable, so a countable subcover forces $I\setminus A$
to be countable.

Conversely, if all filter members have countable complement, the
tree admits a [Rothberger strategy](filter-tree-strategic-powers.md).
Playing any fixed cover in every inning yields a countable subcover. $\blacksquare$
