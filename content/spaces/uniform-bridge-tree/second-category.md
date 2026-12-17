---
value: false
status: lean
lean: TopologyByExample.UniformBridgeTree.meagre
lean_proof: "not_not.mpr TopologyByExample.UniformBridgeTree.meagre"
---
Give the apexes depth zero and each child depth one greater than its
parent. The vertices of depth at most $n$ form a closed set. On each
attached fan its inverse image is either the whole fan or the singleton
$\{q\}$, and every vertex outside it has all its children outside it.

Every open set containing a vertex contains a child of that vertex
by the ultrafilter condition. Hence each nonempty open set contains
vertices of arbitrarily large depth. The closed sets above are nowhere
dense and cover the space. $\blacksquare$
