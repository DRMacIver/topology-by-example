---
name: "Separability implies local separability"
kind: implication
hypotheses: [separable]
conclusion: locally-separable
status: lean
lean: TopologyByExample.LocallySeparableSpace.of_global
---
## Statement

If $X$ is [separable](../properties/separable.md), then $X$ is [locally separable](../properties/locally-separable.md).

## Proof

Take $X$ itself as a neighbourhood of every point. $\blacksquare$
