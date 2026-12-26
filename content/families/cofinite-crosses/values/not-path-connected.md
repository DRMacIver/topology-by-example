---
property: path-connected
value: false
when: [countable-rows]
status: lean
lean: TopologyByExample.CofiniteCross.not_pathConnected
lean_proof: 'fun h ↦ TopologyByExample.CofiniteCross.not_pathConnected (A := A) (B := B) ⟨TopologyByExample.CofiniteCross.nonempty, h.joined⟩'
---
The [projection of a path](../results/paths.md) onto the countable
second factor is [constant](../../cofinite-topology/results/path-components-points.md).
No path can therefore join points in distinct rows. $\blacksquare$
