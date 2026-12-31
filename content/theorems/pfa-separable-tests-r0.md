---
name: Countable metacompactness from hereditary separability, finite dimension and the R₀ axiom under PFA
kind: implication
hypotheses: [hereditarily-separable, finite-dimensional, r0]
conclusion: countably-metacompact
axioms: [pfa]
status: lean
lean: TopologyByExample.SeparableTests.of_r0
lean_proof: "@TopologyByExample.SeparableTests.of_r0 X t h1 h2 h3 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [hereditarily separable](../properties/hereditarily-separable.md),
[finite-dimensional](../properties/finite-dimensional.md) space
with the [$R_0$ axiom](../properties/r0.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

In an $R_0$ space every neighbourhood of $x$ contains
$\overline{\{x\}}$, so this closure is compact.
In particular each point closure is countably compact, so the
[point closure criterion](pfa-separable-tests-criterion.md) applies.
$\blacksquare$
