---
name: 'Strict Fréchet selection in nodec $k_1$-Hausdorff $k_1$-spaces of pointwise countable type'
kind: implication
hypotheses: [nodec, k1-hausdorff, k1-space, pointwise-countable-type]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.strict_of_nodec_type
lean_proof: "@TopologyByExample.Alpha.strict_of_nodec_type X t h1 (.inr ⟨h2, h3⟩) h4"
---
## Statement

Every [nodec](../properties/nodec.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md)
[$k_1$-space](../properties/k1-space.md) of
[pointwise countable type](../properties/pointwise-countable-type.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

By the [compact subspace test](pointwise-countable-type-compact-strict-frechet-test.md)
it suffices to check strict Fréchet selection on compact subspaces.
This holds by the [nodec selection theorem](nodec-compact-subspace-selection.md).
$\blacksquare$
