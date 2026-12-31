---
name: 'Under $\mathsf{MA}(\aleph_1)$, $k_1$-Hausdorff spaces of countable spread and pointwise countable type have $\alpha_1$'
kind: implication
hypotheses: [countable-spread, k1-hausdorff, pointwise-countable-type]
conclusion: alpha-1
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.one
lean_proof: "@TopologyByExample.AlphaSpread.one X t h1 h2 a1 h3"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[countable spread](../properties/countable-spread.md) and
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Every compact subspace is Hausdorff and of countable spread, so is
[first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md)
and hence has [$\alpha_1$](first-countable-implies-alpha-1.md).
Apply the [compact subspace test](pointwise-countable-type-compact-alpha-test.md).
$\blacksquare$
