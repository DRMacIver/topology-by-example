---
name: Normal P-spaces have finite fundamental groups
kind: implication
hypotheses: [normal, p-space]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.LocalHomotopy.finiteFundamentalGroup_of_weak_components
lean_proof: "TopologyByExample.LocalHomotopy.finiteFundamentalGroup_of_weak_components TopologyByExample.PSpace.weakContractible_pathComponent"
---
## Statement

Every [normal](../properties/normal.md) [P-space](../properties/p-space.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

The [path components are weakly contractible](normal-p-space-weakly-contractible-path-components.md).
In particular the
[fundamental group at each point is trivial](weakly-contractible-path-component-homotopy-groups.md),
so it has order one. $\blacksquare$
