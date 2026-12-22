---
name: Asphericity in extremally disconnected quasi-sober spaces with open components
kind: implication
hypotheses: [quasi-sober, extremally-disconnected, open-components]
conclusion: aspherical
status: lean
lean: TopologyByExample.LocalHomotopy.aspherical_of_weak_components
lean_proof: "TopologyByExample.LocalHomotopy.aspherical_of_weak_components (TopologyByExample.weakContractible_pathComponent_of_quasiSober h3)"
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space with [open components](../properties/open-components.md) is
[aspherical](../properties/aspherical.md).

## Proof

Each [path component is contractible](quasi-sober-extremally-disconnected-open-components-contractible-path-components.md),
hence weakly contractible. Thus
[all positive homotopy groups vanish](weakly-contractible-path-component-homotopy-groups.md),
including those in dimensions at least two. $\blacksquare$
