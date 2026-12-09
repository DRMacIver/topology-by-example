---
name: Locally compact connected CW-complexes are Polish
kind: implication
hypotheses:
- cw-complex
- connected
- locally-compact
conclusion: completely-metrizable
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_locallyCompact_polish
lean_proof: "(TopologyByExample.CWComplexes.cw_connected_locallyCompact_polish (X := X)).1"
---
## Statement

Every [locally compact](../properties/locally-compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) is [completely metrizable](../properties/completely-metrizable.md).

## Proof

A locally compact CW-complex is locally finite, so in each connected component every closed cell meets only finitely many other closed cells. By connectedness, the complex has countably many cells and is second-countable, locally compact, and Hausdorff, hence Polish and completely metrizable. $\blacksquare$
