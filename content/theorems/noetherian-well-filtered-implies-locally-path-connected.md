---
name: "Noetherian, Well-filtered implies Locally path connected"
kind: implication
hypotheses: [noetherian, well-filtered]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_noetherian_wellFiltered
---
## Statement

Every [Noetherian](../properties/noetherian.md) [well-filtered](../properties/well-filtered.md) space is [locally path connected](../properties/locally-path-connected.md).

## Proof

A [Noetherian well-filtered space is quasi-sober](noetherian-well-filtered-implies-quasi-sober.md),
and every
[Noetherian quasi-sober space is locally path connected](noetherian-quasi-sober-implies-locally-path-connected.md).
$\blacksquare$
