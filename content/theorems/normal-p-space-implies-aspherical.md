---
name: Normal P-spaces are aspherical
kind: implication
hypotheses: [normal, p-space]
conclusion: aspherical
status: lean
lean: TopologyByExample.LocalHomotopy.aspherical_of_weak_components
lean_proof: "TopologyByExample.LocalHomotopy.aspherical_of_weak_components TopologyByExample.PSpace.weakContractible_pathComponent"
---
## Statement

Every [normal](../properties/normal.md) [P-space](../properties/p-space.md)
is [aspherical](../properties/aspherical.md).

## Proof

Each basepoint lies in a
[weakly contractible path component](normal-p-space-weakly-contractible-path-components.md).
Hence its
[positive homotopy groups vanish](weakly-contractible-path-component-homotopy-groups.md),
in particular those in dimensions at least two. $\blacksquare$
