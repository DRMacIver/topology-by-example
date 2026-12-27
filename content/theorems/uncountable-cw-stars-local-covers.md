---
name: 'Neighbourhoods of the centre of an uncountable CW star'
kind: general
concerns:
  properties: [locally-lindelof, locally-ccc, cw-complex]
status: lean
lean: TopologyByExample.CWStar.local_obstructions
---
## Statement

In the [CW star](../spaces/uncountable-star/index.md) construction,
using any uncountable set of spokes gives a space which is neither
[locally Lindelöf](../properties/locally-lindelof.md) nor
[locally ccc](../properties/locally-ccc.md).

## Proof

Remove the centre from each spoke to obtain pairwise disjoint open
sets. A neighbourhood of the centre contains a positive initial
segment on each spoke. Mark one point other than the centre on
each of these segments. The marked set has closed trace on each
spoke, so it is closed in the weak topology. Use the
[closed transversal criterion](closed-transversals-local-obstruction.md). $\blacksquare$
