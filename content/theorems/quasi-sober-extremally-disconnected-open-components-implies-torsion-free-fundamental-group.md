---
name: Torsion-free fundamental groups in extremally disconnected quasi-sober spaces with open components
kind: implication
hypotheses: [quasi-sober, extremally-disconnected, open-components]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LocalHomotopy.torsionFreeFundamentalGroup_of_weak_components
lean_proof: "TopologyByExample.LocalHomotopy.torsionFreeFundamentalGroup_of_weak_components (TopologyByExample.weakContractible_pathComponent_of_quasiSober h3)"
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space with [open components](../properties/open-components.md) has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The [contractible path components](quasi-sober-extremally-disconnected-open-components-contractible-path-components.md)
are weakly contractible, so
[every based loop contracts](weakly-contractible-path-component-homotopy-groups.md).
In particular there are no nontrivial torsion elements in the
fundamental groups. $\blacksquare$
