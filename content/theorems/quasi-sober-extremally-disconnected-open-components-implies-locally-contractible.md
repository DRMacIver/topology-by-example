---
name: Local contractibility in extremally disconnected quasi-sober spaces with open components
kind: implication
hypotheses: [quasi-sober, extremally-disconnected, open-components]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.localContractible_of_quasiSober_extremallyDisconnected
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[extremally disconnected](../properties/extremally-disconnected.md) space
with [open components](../properties/open-components.md) is
[locally contractible](../properties/locally-contractible.md).

## Proof

Intersect any open neighbourhood of a point with its component.
This gives a smaller open neighbourhood. The component has a
[generic point](quasi-sober-extremally-disconnected-open-components-contractible-path-components.md),
which belongs to every nonempty relatively open set. It remains
generic in the smaller neighbourhood, making that neighbourhood
[contractible](has-generic-point-implies-contractible.md).
$\blacksquare$
