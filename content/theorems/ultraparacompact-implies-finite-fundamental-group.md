---
name: 'Ultraparacompact spaces have finite fundamental groups'
kind: implication
hypotheses: [ultraparacompact]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.UltraparacompactSpace.finitePiOne
---
## Statement

The fundamental group at every point of an [ultraparacompact](../properties/ultraparacompact.md)
space is [finite](../properties/finite-fundamental-group.md).

## Proof

Each fundamental group is
[trivial](ultraparacompact-trivial-fundamental-group.md), hence finite. $\blacksquare$
