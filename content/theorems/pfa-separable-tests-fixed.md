---
name: Countable metacompactness from hereditary separability, finite dimension and fixed points under PFA
kind: implication
hypotheses: [hereditarily-separable, finite-dimensional, fixed-point-property]
conclusion: countably-metacompact
axioms: [pfa]
status: lean
lean: TopologyByExample.SeparableTests.of_fixed
lean_proof: "@TopologyByExample.SeparableTests.of_fixed X t h1 h2 h3 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [hereditarily separable](../properties/hereditarily-separable.md),
[finite-dimensional](../properties/finite-dimensional.md) space
with the [fixed point property](../properties/fixed-point-property.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

The fixed point property gives each point a
[closed specialisation](fixed-point-property-closed-specialization.md).
In finite dimension this gives
[compact point closures](finite-dimensional-compact-point-closures.md).
In particular each point closure is countably compact, so the
[point closure criterion](pfa-separable-tests-criterion.md) applies.
$\blacksquare$
