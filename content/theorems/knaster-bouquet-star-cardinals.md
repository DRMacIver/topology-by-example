---
name: 'Star and weak covering degrees in Knaster–Kuratowski bouquets'
kind: general
concerns:
  properties: [star-lindelof, strongly-star-lindelof, weakly-lindelof, almost-lindelof, almost-hereditarily-lindelof]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.star_cardinals
---
## Statement

For the [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
over $X$, the star-Lindelöf degree, weak extent, weak Lindelöf
degree, almost Lindelöf degree and almost hereditary Lindelöf degree
are all $\max(\aleph_0,|X|)$.

## Proof

Mark the same point in every open petal. These points form a
[closed discrete set](knaster-bouquet-index.md). Choose a
neighbourhood of the mark in the punctured fan bounded away from
both the apex and the foot. Its copies are pairwise disjoint and
[locally finite](knaster-bouquet-sigma-locally-finite-pi-base.md).
The [open expansion bound](star-lindelof-locally-countable-expansion.md)
now gives $|X|$ as a lower bound for the star-Lindelöf degree.

This degree is at most the weak extent, which is at most the
Lindelöf degree. It is also at most the weak Lindelöf degree,
followed in increasing order by the almost Lindelöf degree,
the almost hereditary Lindelöf degree and the hereditary
Lindelöf degree. Both [upper bounds](knaster-bouquet-network-weight.md)
are $\max(\aleph_0,|X|)$. $\blacksquare$
