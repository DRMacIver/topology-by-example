---
name: Countable metacompactness from fixed points and a network in finite dimension
kind: implication
hypotheses: [finite-dimensional, sigma-locally-finite-network, fixed-point-property]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countablyMetacompact_of_fixedPoints
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md) space
with the [fixed point property](../properties/fixed-point-property.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

The fixed point property gives each point a
[closed specialisation](fixed-point-property-closed-specialization.md).
In finite dimension this gives
[compact point closures](finite-dimensional-compact-point-closures.md).
Apply the [point closure criterion](finite-dimension-network-countable-metacompactness.md).
$\blacksquare$
