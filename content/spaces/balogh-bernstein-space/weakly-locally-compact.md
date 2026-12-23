---
value: false
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness.completeBernsteinSpace_not_weaklyLocallyCompactSpace
lean_proof: "haveI := Cardinal.infinite_iff.mpr (Cardinal.aleph0_le_continuum.trans_eq TopologyByExample.MainClosures.baloghDowker_cardinal_eq.symm); TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness.completeBernsteinSpace_not_weaklyLocallyCompactSpace"
---
## Proof

The space $D$ is [Hausdorff](../balogh-dowker/t2.md) and [infinite](../balogh-dowker/cardinality-c.md), and [complete Bernstein spaces over infinite Hausdorff spaces are not weakly locally compact](../../theorems/complete-bernstein-space-not-weakly-locally-compact.md). $\blacksquare$
