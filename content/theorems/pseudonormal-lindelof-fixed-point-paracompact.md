---
name: Paracompactness of pseudonormal Lindelöf spaces with the fixed-point property
kind: implication
hypotheses: [pseudonormal, lindelof, fixed-point-property]
conclusion: paracompact
status: lean
lean: TopologyByExample.MinimalSeparation.paracompact_of_fixedPoint
lean_proof: "@TopologyByExample.MinimalSeparation.paracompact_of_fixedPoint X t h1 h2 h3"
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[Lindelöf](../properties/lindelof.md) space with the
[fixed-point property](../properties/fixed-point-property.md)
is [paracompact](../properties/paracompact.md).

## Proof

Each point has a [closed specialisation](fixed-point-property-closed-specialization.md).
Its singleton closure satisfies the
[countable class criterion](countable-minimal-specialisations-paracompact.md).
$\blacksquare$
