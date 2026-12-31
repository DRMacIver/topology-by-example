---
name: Countable metacompactness from hereditary separability, finite dimension and closed discrete kernels under PFA
kind: implication
hypotheses: [hereditarily-separable, finite-dimensional, van-douwen-d-space]
conclusion: countably-metacompact
axioms: [pfa]
status: lean
lean: TopologyByExample.SeparableTests.of_d
lean_proof: "@TopologyByExample.SeparableTests.of_d X t h1 h2 a1 h3"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [hereditarily separable](../properties/hereditarily-separable.md),
[finite-dimensional](../properties/finite-dimensional.md) space
with the [D-space property](../properties/van-douwen-d-space.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

A closed discrete kernel gives each point a closed specialisation.
In finite dimension this gives
[compact point closures](finite-dimensional-compact-point-closures.md).
In particular each point closure is countably compact, so the
[point closure criterion](pfa-separable-tests-criterion.md) applies.
$\blacksquare$
