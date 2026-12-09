---
name: Connected locally compact CW-complexes are separable
kind: implication
hypotheses:
- cw-complex
- connected
- locally-compact
conclusion: separable
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_locallyCompact_separable
---
## Statement

Every [connected](../properties/connected.md) [locally compact](../properties/locally-compact.md) [CW-complex](../properties/cw-complex.md) is [separable](../properties/separable.md).

## Proof

In a locally compact CW-complex every closed cell has a compact neighbourhood and therefore meets only finitely many other closed cells. Starting from any cell, the union of all closed cells reachable in finitely many adjacency steps is a nonempty clopen subset, hence all of $X$ by connectedness. Thus $X$ is a countable union of separable closed cells and is separable. $\blacksquare$
