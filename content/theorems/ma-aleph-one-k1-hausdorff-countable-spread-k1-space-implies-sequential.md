---
name: 'Under $\mathsf{MA}(\aleph_1)$, $k_1$-Hausdorff $k_1$-spaces of countable spread are sequential'
kind: implication
hypotheses: [k1-hausdorff, countable-spread, k1-space]
conclusion: sequential
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.sequential
lean_proof: "@TopologyByExample.AlphaSpread.sequential X t h2 h3 (.inr h1) a1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md)
[$k_1$-space](../properties/k1-space.md)
of [countable spread](../properties/countable-spread.md)
is [sequential](../properties/sequential.md).

## Proof

Every compact subspace is Hausdorff and inherits countable spread,
so is [first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
A sequentially closed set therefore meets each compact subspace in a
relatively closed subset. The $k_1$ condition makes it closed.
$\blacksquare$
