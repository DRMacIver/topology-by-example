---
name: "Σ-compactness implies local σ-compactness"
kind: implication
hypotheses: [sigma-compact]
conclusion: locally-sigma-compact
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.of_global
---
## Statement

If $X$ is [σ-compact](../properties/sigma-compact.md), then $X$ is [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Take $X$ itself as a neighbourhood of every point. $\blacksquare$
