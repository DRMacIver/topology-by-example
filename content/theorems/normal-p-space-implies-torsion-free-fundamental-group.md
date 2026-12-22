---
name: Normal P-spaces have torsion-free fundamental groups
kind: implication
hypotheses: [normal, p-space]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LocalHomotopy.torsionFreeFundamentalGroup_of_weak_components
lean_proof: "TopologyByExample.LocalHomotopy.torsionFreeFundamentalGroup_of_weak_components TopologyByExample.PSpace.weakContractible_pathComponent"
---
## Statement

Every [normal](../properties/normal.md) [P-space](../properties/p-space.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each [path component is weakly contractible](normal-p-space-weakly-contractible-path-components.md).
Thus [every based loop contracts](weakly-contractible-path-component-homotopy-groups.md)
and no fundamental group contains a nonidentity element of finite order.
$\blacksquare$
