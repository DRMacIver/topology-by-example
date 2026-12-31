---
name: Countable metacompactness from hereditary separability, finite dimension and a periodic action under PFA
kind: implication
hypotheses: [hereditarily-separable, finite-dimensional, finitely-many-orbits, torsion-homeomorphism-group]
conclusion: countably-metacompact
axioms: [pfa]
status: lean
lean: TopologyByExample.SeparableTests.of_orbits
lean_proof: "@TopologyByExample.SeparableTests.of_orbits X t h1 h2 h3 h4 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [hereditarily separable](../properties/hereditarily-separable.md),
[finite-dimensional](../properties/finite-dimensional.md) space
with [finitely many orbits](../properties/finitely-many-orbits.md)
and a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

In finite dimension the action ensures
[compact point closures](finite-dimension-orbit-point-closures.md).
In particular each point closure is countably compact, so the
[point closure criterion](pfa-separable-tests-criterion.md) applies.
$\blacksquare$
