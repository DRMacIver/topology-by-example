---
property: strongly-locally-homogeneous
value: true
status: lean
lean: TopologyByExample.Canjar.strongly_locally_homogeneous
lean_proof: 'TopologyByExample.Canjar.strongly_locally_homogeneous p.val J'
---
Inside any basic cylinder take two arrays $x,y$. Flip the entries
where they differ, on all arrays of this cylinder. This is a
translation for the [group operation](group.md). It preserves the
cylinder since $x,y$ agree on its prescribed entries. The cylinder
is clopen, so extending by the identity elsewhere gives an
autohomeomorphism taking $x$ to $y$. $\blacksquare$
