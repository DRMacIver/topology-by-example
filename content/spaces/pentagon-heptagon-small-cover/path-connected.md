---
value: true
status: lean
lean: TopologyByExample.PolygonCover.connected
lean_proof: "TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.PolygonCover.connected)"
---
A segment in any of the faces making up $K$ joins each point of
the face to a corner. The entire edge graph of the ambient cube is
present, so the corners are joined by edge paths. Project these
paths to $X$. $\blacksquare$
