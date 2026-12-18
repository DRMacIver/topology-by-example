---
name: 'Ultraparacompact spaces are semilocally simply connected'
kind: implication
hypotheses: [ultraparacompact]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.UltraparacompactSpace.semiSimple
---
## Statement

Every [ultraparacompact](../properties/ultraparacompact.md) space is
[semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Each fundamental group is
[trivial](ultraparacompact-trivial-fundamental-group.md), so the whole
space serves as the required neighbourhood at every point. $\blacksquare$
