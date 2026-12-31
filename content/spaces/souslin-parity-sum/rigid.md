---
value: true
status: lean
lean: TopologyByExample.ProjectiveParity.Family.rigid
lean_proof: by exact (TopologyByExample.ProjectiveParity.family required_pos_diamond).rigid
---
The space has no isolated points, since
[each point is approached by two disjoint open sets](../../theorems/souslin-marker-split-open.md)
in its own summand. Now apply
[rigidity of subspaces without isolated points](results/rigid-subspaces.md)
to the space itself. $\blacksquare$
