---
value: false
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.not_extent
lean_proof: "by have := TopologyByExample.BouquetClassical.deleted_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent"
---
## Proof

Deleting the corner from $[0,\omega_1]\times[0,\omega]$ leaves its size $\aleph_1$ unchanged.
Mark the same point at height $1/4$ on a leg over a deleted-interval endpoint in every open petal. The marked
points are discrete since the open petals separate them. They form a closed
set as well. Inside each petal the marked singleton is closed, while balls
at the apex and collars at the feet of sufficiently small common radius
miss every mark. $\blacksquare$
