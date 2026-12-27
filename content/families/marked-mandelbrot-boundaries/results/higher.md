---
name: 'Higher homotopy and integral homology of the boundaries'
status: lean
lean: TopologyByExample.curveGroups_frontier_markedMandelbrotSet
order: 15
---
## Statement

For every mark $z$, the fundamental groups and integral homology
of $\partial M_z$ are torsion-free. All homotopy groups and integral
homology groups in degrees at least two vanish.

## Proof

Since $M_z$ is [compact](../../marked-mandelbrot-sets/values/compact.md)
its frontier has empty interior in the plane. Now apply the
[empty interior theorem](../../../theorems/thin-plane-groups.md). $\blacksquare$
