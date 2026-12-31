---
name: 'Nodec $R_1$ spaces of pointwise countable type are strictly Fréchet–Urysohn'
kind: implication
hypotheses: [nodec, r1, pointwise-countable-type]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.strict_of_nodec_type
lean_proof: "@TopologyByExample.Alpha.strict_of_nodec_type X t h1 (.inl h2) h3"
---
## Statement

Every [nodec](../properties/nodec.md) [$R_1$](../properties/r1.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Such a space is [compactly coherent](r1-pointwise-countable-type-imply-k1-space.md).
Its compact subspaces admit [strict Fréchet selection](nodec-compact-subspace-selection.md),
so the [compact subspace test](pointwise-countable-type-compact-strict-frechet-test.md)
applies. $\blacksquare$
