---
name: 'Total countable compactness below $2^{\mathfrak t}$'
kind: general
concerns:
  properties: [totally-countably-compact, sequentially-compact]
status: lean
lean: TopologyByExample.CompactSplitting.total
---
## Statement

A [totally countably compact](../properties/totally-countably-compact.md)
space of cardinality less than $2^{\mathfrak t}$ is
[sequentially compact](../properties/sequentially-compact.md),
where $\mathfrak t$ is the
[tower number](../axioms/tower-number-aleph-one.md).

## Proof

Pass to a subsequence in a compact set. This set also has fewer than
$2^{\mathfrak t}$ points, so the [carrier bound](compact-carrier-tree-bound.md)
gives a further subsequence converging there. $\blacksquare$
