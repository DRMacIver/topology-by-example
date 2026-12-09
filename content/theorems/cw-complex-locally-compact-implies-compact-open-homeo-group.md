---
name: Locally compact CW-complexes have a compact-open topological homeomorphism group
kind: implication
hypotheses:
- cw-complex
- locally-compact
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.CWComplexes.cw_locallyCompact_compactOpenHomeoGroup
---
## Statement

Every [locally compact](../properties/locally-compact.md) [CW-complex](../properties/cw-complex.md) has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Every CW-complex is Hausdorff and locally connected, so by Arens's theorem local compactness implies that $\operatorname{Homeo}(X)$ with the compact-open topology is a topological group. $\blacksquare$
