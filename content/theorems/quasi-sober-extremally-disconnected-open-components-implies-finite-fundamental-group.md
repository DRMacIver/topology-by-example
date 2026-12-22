---
name: Finite fundamental groups in extremally disconnected quasi-sober spaces with open components
kind: implication
hypotheses: [quasi-sober, extremally-disconnected, open-components]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.LocalHomotopy.finiteFundamentalGroup_of_weak_components
lean_proof: "TopologyByExample.LocalHomotopy.finiteFundamentalGroup_of_weak_components (TopologyByExample.weakContractible_pathComponent_of_quasiSober h3)"
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space with [open components](../properties/open-components.md) has
[finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

The [path components are contractible](quasi-sober-extremally-disconnected-open-components-contractible-path-components.md).
They are therefore weakly contractible, so the
[fundamental group at every point is trivial](weakly-contractible-path-component-homotopy-groups.md)
and in particular finite. $\blacksquare$
