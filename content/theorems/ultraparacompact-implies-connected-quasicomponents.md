---
name: 'Ultraparacompact spaces have connected quasicomponents'
kind: implication
hypotheses: [ultraparacompact]
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.UltraparacompactSpace.connectedQuasicomponents
---
## Statement

Every [ultraparacompact](../properties/ultraparacompact.md) space has
[connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

For any two distinct components, the complement of the second is
an open neighbourhood of the first. It therefore contains a
[clopen neighbourhood](ultraparacompact-clopen-neighbourhood.md)
of the first. $\blacksquare$
