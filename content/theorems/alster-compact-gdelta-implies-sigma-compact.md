---
name: A compact Gδ test for σ-compactness
kind: general
concerns: {properties: [alster, sigma-compact]}
status: lean
lean: TopologyByExample.Alster.sigmaCompact
---
## Statement

If every compact subset of an [Alster](../properties/alster.md) space lies in a compact $G_\delta$
set, then the space is [σ-compact](../properties/sigma-compact.md).

## Proof

The family of all compact $G_\delta$ sets captures every compact subset
in one member. A [countable subcover](alster-compact-gdelta-covers.md)
is a countable compact cover. $\blacksquare$
