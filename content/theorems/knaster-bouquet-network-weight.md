---
name: 'Eight cardinal functions of the Knaster–Kuratowski bouquet'
kind: general
concerns:
  properties: [countable-network, countable-extent, countable-spread, countable-chain-condition, hereditarily-lindelof, hereditarily-separable, separable, lindelof]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.covering_cardinals
---
## Statement

Let $B$ be the [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md)
over $X$. With all cardinal functions taking values at least $\aleph_0$,
$$c(B)=d(B)=e(B)=s(B)=L(B)=hd(B)=hL(B)=nw(B)=\max(\aleph_0,|X|).$$
In order these are cellularity, density, extent, spread, Lindelöf
degree, hereditary density, hereditary Lindelöf degree and network
weight.

## Proof

The open petals are pairwise disjoint, so $c(B)\geq |X|$. Choosing
the same interior point of the fan in every petal gives a closed
discrete set, as [small balls and collars miss the marks](knaster-bouquet-index.md).
Thus $e(B)\geq |X|$.

For each fan copy take the images of a countable base of the fan.
These sets, together with the apex singleton, form a network. Indeed,
the inverse image of an open neighbourhood under a fan inclusion is
open in the fan. This gives $nw(B)\leq\max(\aleph_0,|X|)$.
Now use $c\leq d\leq nw$, $e\leq L\leq nw$,
$e\leq s\leq hd\leq nw$ and $s\leq hL\leq nw$. $\blacksquare$
