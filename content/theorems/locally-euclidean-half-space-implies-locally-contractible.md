---
name: 'Euclidean half-space charts give local contractibility'
kind: implication
hypotheses: [locally-euclidean-half-space]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.LocalModels.localContractible_of_half
---
## Statement

If a space is [locally a Euclidean half-space](../properties/locally-euclidean-half-space.md)
it is [locally contractible](../properties/locally-contractible.md).

## Proof

Take a chart at a point $p$ with image open in $H^n$. The intersections
of $H^n$ with sufficiently small open balls about the image of $p$ lie in
the chart image and form a neighbourhood base there. Each intersection is
convex, so contracts by straight lines to its centre. Pull these sets back
through the chart to obtain a base of open contractible neighbourhoods of $p$. $\blacksquare$
