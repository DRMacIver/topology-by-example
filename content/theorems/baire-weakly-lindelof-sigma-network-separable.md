---
name: Separability of weakly Lindelöf Baire spaces with a $\sigma$-locally finite network
kind: implication
hypotheses: [weakly-lindelof, baire, sigma-locally-finite-network]
conclusion: separable
status: lean
lean: TopologyByExample.separable_of_weaklyLindelof_baire_network
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[Baire space](../properties/baire.md) with a
[$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md)
is [separable](../properties/separable.md).

## Proof

In each locally finite layer keep the network members whose closures
have nonempty interior. These interiors still form a locally finite
indexed family, since any open set meeting a closure meets the
original set. Cover the space by open sets each meeting only finitely
many of the interiors. Countably many of these open sets have dense
union, so together they meet every such interior. Thus only countably
many members are kept.

Within each layer the discarded members have nowhere dense union.
Indeed, their closures form a locally finite family of closed nowhere
dense sets. Its union is closed and contains no nonempty open set,
since locally only finitely many of the sets occur.

By the Baire property each nonempty open set has a point outside
all discarded members, so it contains a retained network member.
Choosing one point from each retained member gives a countable
dense set. $\blacksquare$
