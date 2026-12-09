---
name: Connected CW-complexes are path connected
kind: implication
hypotheses:
- cw-complex
- connected
conclusion: path-connected
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_pathPreconnected
---
## Statement

Every [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) is [path connected](../properties/path-connected.md).

## Proof

Every CW-complex is locally path-connected, so its path components are open and hence clopen; connectedness therefore forces path-connectedness. $\blacksquare$
