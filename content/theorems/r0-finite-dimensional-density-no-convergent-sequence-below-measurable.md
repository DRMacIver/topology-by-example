---
name: A bound below every measurable cardinal for finite-dimensional R₀ spaces with no nontrivial convergent sequence
kind: implication
hypotheses: [r0, finite-dimensional, density-at-most-c, ~has-nontrivial-convergent-sequence]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.dimension_sequence
lean_proof: "@TopologyByExample.BelowMeasurable.dimension_sequence X t h1 h2 h3 h4"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[R₀](../properties/r0.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
with [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Within one class of topologically indistinguishable points, every
sequence converges to every member of the class. An infinite class
would therefore give an injective convergent sequence, so each class
is finite.

Apply the [bound for finite-dimensional R₀ spaces with countable classes](r0-finite-dimensional-density-countable-classes-below-measurable.md).
$\blacksquare$
