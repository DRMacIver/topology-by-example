---
value: false
status: lean
lean: TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_hasDispersionPoint
---
## Proof

Remove a vertex and its finite chain of ancestors. All children of each surviving vertex
survive, and only finitely many $a_n$ are lost. The clopen-set argument for
[biconnectedness](biconnected.md) still applies on the surviving vertices, because the remaining
indices belong to the free ultrafilter. This gives a connected set with at least two points
avoiding the chosen vertex. $\blacksquare$
