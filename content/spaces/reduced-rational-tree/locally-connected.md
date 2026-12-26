---
value: false
status: lean
lean: TopologyByExample.ReducedRationalTree.not_locallyConnected
lean_proof: >-
  fun h ↦ TopologyByExample.ReducedRationalTree.not_locallyConnected
  ((TopologyByExample.Homeomorph.locallyConnectedSpace_iff TopologyByExample.RationalTree.quotientHomeomorph).mp h)
---
Take the all-zero vertex of level zero and its sector $S(0,0,\mathbb Q)$.
On this sector the map $(m,b)\mapsto b_0$ is continuous, since the
preimage of an open set $U$ is the open union of sectors with
level-zero label in $U$. Its image on a connected
subset must be a singleton if nonempty, as the rationals are totally
disconnected. Every neighbourhood of the chosen vertex contains
level-zero vertices with distinct last labels. Hence no connected
neighbourhood fits in this sector. $\blacksquare$
