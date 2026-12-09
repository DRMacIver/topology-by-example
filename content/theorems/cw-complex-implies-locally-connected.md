---
name: CW-complexes are locally connected
kind: implication
hypotheses:
- cw-complex
conclusion: locally-connected
status: lean
lean: TopologyByExample.CWComplexes.cw_locallyConnected
---
## Statement

Every [CW-complex](../properties/cw-complex.md) is [locally connected](../properties/locally-connected.md).

## Proof

Every CW-complex is locally path-connected, and every locally path-connected space is locally connected. $\blacksquare$
