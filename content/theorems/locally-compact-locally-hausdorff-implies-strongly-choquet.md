---
name: 'Locally compact locally Hausdorff spaces are strongly Choquet'
kind: implication
hypotheses: [locally-compact, locally-hausdorff]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.of_locallyHausdorff
---
## Statement

Every [locally compact](../properties/locally-compact.md),
[locally Hausdorff](../properties/locally-hausdorff.md) space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

At each round take a compact neighbourhood of the marked point
inside both the first player’s move and a Hausdorff neighbourhood
of that point. Reply with its interior.

The compact neighbourhoods are nested. All are contained in the first
Hausdorff neighbourhood, so each is closed there. They therefore have a
common point by compactness of the first, and this point belongs to all
the first player’s moves. $\blacksquare$
