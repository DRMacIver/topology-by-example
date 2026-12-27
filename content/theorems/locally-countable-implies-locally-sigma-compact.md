---
name: "Local countability gives local σ-compactness"
kind: implication
hypotheses: [locally-countable]
conclusion: locally-sigma-compact
status: lean
lean: TopologyByExample.LocallyCountableSpace.sigmaCompact
---
## Statement

If $X$ is [locally countable](../properties/locally-countable.md), then $X$ is [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Choose a countable neighbourhood of each point. This neighbourhood is a countable union of compact singletons. $\blacksquare$
