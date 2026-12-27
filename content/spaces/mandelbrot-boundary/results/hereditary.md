---
name: 'Every connected subset is locally connected'
status: lean
lean: TopologyByExample.MandelbrotBoundary.hereditarilyLocallyConnected
order: 20
---
## Statement

Every connected subset of $B$ is locally connected.

## Proof

The boundary is [compact](../compact.md), metrizable and
[finitely Suslinian](finitely-suslinian.md). The
[hereditary local connectedness theorem](../../../theorems/finitely-suslinian-hereditary.md)
applies even if the subset is not closed. $\blacksquare$
