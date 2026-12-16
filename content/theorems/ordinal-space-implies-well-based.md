---
name: 'Ordinal spaces are well-based'
kind: implication
hypotheses: [ordinal-space]
conclusion: well-based
status: lean
lean: TopologyByExample.OrdinalTopologySpace.wellBased
cross_ids:
  pi-base: [T000492]
---
## Statement

Every [ordinal space](../properties/ordinal-space.md) is [well-based](../properties/well-based.md).

## Proof

At a nonminimum point $x$, the intervals $(y,x]$ for $y<x$ form a
neighbourhood base. They are open because $x$ either has an immediate
successor or is last. Their order by reverse inclusion is the well order
of their left endpoints. The minimum, when present, is isolated. $\blacksquare$
