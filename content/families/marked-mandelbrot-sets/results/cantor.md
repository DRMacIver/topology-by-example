---
name: 'The Cantor criterion'
status: lean
lean: TopologyByExample.homeomorph_cantor_markedMandelbrotSet_iff
order: 13
---
## Statement

$M_z$ is homeomorphic to the Cantor set exactly when it is totally disconnected.

## Proof

Cantor space is totally disconnected since a coordinate separates
any two distinct sequences. For the converse $M_z$ is
[nonempty](../values/nonempty.md), [compact](../values/compact.md) and
metrizable, with [no isolated points](../values/has-isolated-point.md).
Total disconnectedness gives a clopen basis by compactness.
Apply [Brouwer's theorem](../../../theorems/brouwer-cantor-characterisation.md). $\blacksquare$
