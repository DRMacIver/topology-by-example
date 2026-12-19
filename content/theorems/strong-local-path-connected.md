---
name: "Path connected strongly locally homogeneous spaces are locally path connected"
kind: implication
hypotheses: [strongly-locally-homogeneous, path-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.StrongLocalPaths.of_path_connected
---
## Statement

Every [path connected](../properties/path-connected.md),
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space is [locally path connected](../properties/locally-path-connected.md).

## Proof

A path connected space has
[open path components](path-connected-implies-open-path-components.md).
Under strong local homogeneity [this suffices](strong-local-open-path-components.md). $\blacksquare$
