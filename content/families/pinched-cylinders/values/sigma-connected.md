---
property: sigma-connected
value: true
when: [dense]
status: lean
lean: TopologyByExample.PinchedCylinder.sigmaConnected
lean_proof: "TopologyByExample.PinchedCylinder.sigmaConnected d h_dense"
---
Suppose $P(d)$ is partitioned into countably many closed sets. The endpoints of a path must belong to the same piece, since the inverse images of the pieces form a countable closed partition of the unit interval, which is [$\sigma$-connected](../../../theorems/sierpinski-theorem.md). Consecutive marked lines meet and each is path connected, so one piece contains all marked lines. These lines have [dense union](connected.md), and the piece is closed. $\blacksquare$
