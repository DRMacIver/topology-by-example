---
property: trivial-first-homology
value: false
when: [plane]
status: lean
lean: TopologyByExample.AsphericalWedges.first
lean_proof: "fun h ↦ (TopologyByExample.AsphericalWedges.first m o).mp h h_plane"
---
The [comparison](../../../theorems/kan-thurston-finite-orders.md)
for $P$ identifies its first integral homology with
[$\mathbb Z/2$](../../../spaces/real-projective-plane/trivial-first-homology.md).
It embeds in $H_1(Z;\mathbb Z)$ since collapsing every other summand
retracts $Z$ onto $P$. $\blacksquare$
