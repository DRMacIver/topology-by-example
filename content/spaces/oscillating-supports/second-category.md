---
value: false
status: lean
lean: TopologyByExample.OscillatingSupports.meagre
lean_proof: "fun h ↦ h TopologyByExample.OscillatingSupports.meagre"
---
All codes at rank zero are admitted. For a row $x$ the set
$\{q:x(0,q)=1\}$ is clopen in the code space by the
[coding condition](index.md). There are only countably many such clopen
sets. For each one, the rows that give exactly that set form a closed
subspace, by fixing the bit at every rank-zero label. Each such subspace
has empty interior, since in a nonempty open set
[only finitely many bits](../../theorems/oscillating-supports-free-columns.md)
can be fixed at admitted labels. Thus the space is meagre. $\blacksquare$
