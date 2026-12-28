---
name: 'Dense compact sets witness compact-boundedness'
kind: general
concerns:
  properties: [compact-bounded]
status: lean
lean: TopologyByExample.CompactBoundedSpace.of_compact_dense
---
## Statement

A space containing a dense compact set is
[compact-bounded](../properties/compact-bounded.md).

## Proof

A dense compact set meets every nonempty open set, so the same set works
for every sequence. $\blacksquare$
