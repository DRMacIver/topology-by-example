---
name: 'Cremer parameters are meagre on the whole boundary'
status: lean
lean: TopologyByExample.MandelbrotBoundary.isMeagre_cremer
order: 39
---
## Statement

The parameters in $B$ with a Cremer cycle form a meagre set.

## Proof

The multiplier of a Cremer cycle has modulus one, whereas
[all cycles repel](repelling.md) on a residual set in $B$.
Hence the Cremer parameters lie in its meagre complement. $\blacksquare$
