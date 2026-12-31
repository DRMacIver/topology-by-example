---
name: 'Fréchet selection in $k_1$-Hausdorff $k_1$-spaces of countable spread and pointwise countable type under $\mathsf{MA}(\aleph_1)$'
kind: implication
hypotheses: [countable-spread, k1-hausdorff, k1-space, pointwise-countable-type]
conclusion: frechet-urysohn
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.frechet
lean_proof: "@TopologyByExample.AlphaSpread.frechet X t h1 h2 h3 a1 h4"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md)
[$k_1$-space](../properties/k1-space.md) of
[countable spread](../properties/countable-spread.md) and
[pointwise countable type](../properties/pointwise-countable-type.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Every compact subspace is Hausdorff and of countable spread, hence
[first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
This gives Fréchet selection there. Apply the
[compact subspace test for Fréchet selection](pointwise-countable-type-compact-frechet-test.md).
$\blacksquare$
