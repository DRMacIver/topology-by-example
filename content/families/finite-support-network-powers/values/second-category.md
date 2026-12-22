---
property: second-category
value: false
status: lean
when: [uncountable]
lean: TopologyByExample.FiniteNetworkPower.meagre
lean_proof: "not_not.mpr (TopologyByExample.FiniteNetworkPower.meagre (ι := I))"
---
The network is meagre. Indeed, it is σ-compact, and the interior of
a compact subset would give a locally compact open subspace. A
nonempty such open set would contain a nontrivial connected open
neighbourhood by local connectedness and the absence of isolated points.
A connected, locally connected, locally compact metrizable space is
path connected, contradicting total path disconnectedness.

A coordinate projection is continuous and open, since its image on
a nonempty basic open set is the corresponding open coordinate
restriction. Pull back a countable nowhere dense cover of the
network along this projection. $\blacksquare$
