---
name: 'Neighbourhoods of the apex of a Knaster–Kuratowski bouquet'
kind: general
concerns:
  properties: [locally-lindelof, locally-ccc, countable]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.local_obstructions
---
## Statement

A [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over an
uncountable space is neither [locally Lindelöf](../properties/locally-lindelof.md)
nor [locally ccc](../properties/locally-ccc.md).

## Proof

Every neighbourhood of the apex contains the same cap of positive
radius in each open petal. This cap contains a point $w$ of the
fan distinct from the apex and foot. Otherwise removing the foot
from the corresponding open ball in the fan would leave the apex
as an open singleton, contradicting connectedness.

Mark the copy of $w$ in each open petal. The marked set is closed.
It is closed within each open petal, and sufficiently small apex
balls and base collars miss every mark. The open petals are
pairwise disjoint, so the
[closed transversal criterion](closed-transversals-local-obstruction.md)
applies. $\blacksquare$
