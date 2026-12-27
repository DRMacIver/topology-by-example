---
value: true
status: lean
lean: TopologyByExample.CDHBernstein.planar
lean_proof: 'letI := TopologyByExample.CDHBernstein.Bernstein.punctiform (TopologyByExample.CDHBernstein.flexible (ℝ × ℝ) required_pos_ch).property; TopologyByExample.CDHBernstein.planar Topology.IsEmbedding.subtypeVal'
---
A Bernstein subset of the plane is
[punctiform](../../families/bernstein-colors/values/punctiform.md).
Apply the [dimension bound for punctiform planar spaces](../../theorems/punctiform-plane-dimension.md)
to the inclusion. $\blacksquare$
