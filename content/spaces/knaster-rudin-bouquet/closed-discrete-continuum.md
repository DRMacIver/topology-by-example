---
value: true
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.closed_discrete
lean_proof: "TopologyByExample.KnasterDowkerBouquet.closed_discrete TopologyByExample.RudinDowker.continuum_le_cardinal"
---
## Proof

[Rudin’s space](../rudin-dowker-space/results/cardinal-comparisons.md) has size at least $\mathfrak c$.
Mark the same point at height $1/4$ on a leg over a deleted-interval endpoint in every open petal. The marked
points are discrete since the open petals separate them. They form a closed
set as well. Inside each petal the marked singleton is closed, while balls
at the apex and collars at the feet of sufficiently small common radius
miss every mark. $\blacksquare$
