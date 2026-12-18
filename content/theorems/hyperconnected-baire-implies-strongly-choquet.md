---
name: Hyperconnected Baire spaces are strongly Choquet
kind: implication
hypotheses: [hyperconnected, baire]
conclusion: strongly-choquet
axioms: []
status: lean
lean: TopologyByExample.StronglyChoquetSpace.hyperconnected_baire
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md)
[Baire](../properties/baire.md) space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

Return the open set just played at each round. Every nonempty open set is
dense by hyperconnectedness, so the Baire property makes the intersection
of the first player's moves dense. It therefore meets the first move,
which is nonempty. In the empty space the first player cannot start.
$\blacksquare$
