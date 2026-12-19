---
name: "Nonconstant paths and local path connectedness in homogeneous T₀ spaces"
kind: implication
hypotheses: [strongly-locally-homogeneous, homogeneous, t0, ~totally-path-disconnected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.StrongLocalPaths.of_not_pathless
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
If $X$ is [T₀](../properties/t0.md) and fails to be
[totally path disconnected](../properties/totally-path-disconnected.md),
then $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Some path joins distinct points. By the T₀ axiom these points are
distinguishable, so [one such path suffices](strong-local-distinguishable-path.md). $\blacksquare$
