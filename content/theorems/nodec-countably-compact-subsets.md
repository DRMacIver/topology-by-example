---
name: 'Countably compact subsets of nodec spaces'
kind: general
concerns:
  properties: [nodec, countably-compact, sequentially-compact]
status: lean
lean: TopologyByExample.NodecSpace.isSeqCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) subspace
of a [nodec](../properties/nodec.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

The nodec condition [passes to subspaces](subspace-nodec.md). Apply
[sequential compactness for countably compact nodec spaces](nodec-countably-compact-imply-sequentially-compact.md)
to the subspace. $\blacksquare$
