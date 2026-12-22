---
name: 'Countable discrete spaces are ordinal spaces'
kind: implication
hypotheses: [countable, discrete]
conclusion: ordinal-space
status: lean
lean: TopologyByExample.OrdinalTopologySpace.of_discrete
cross_ids:
  pi-base: [T000493]
---
## Statement

Every countable [discrete](../properties/discrete.md) space is an [ordinal space](../properties/ordinal-space.md).

## Proof

Order a finite space as a finite ordinal and a countably infinite one
as the natural numbers. In either case the order topology is discrete. $\blacksquare$
