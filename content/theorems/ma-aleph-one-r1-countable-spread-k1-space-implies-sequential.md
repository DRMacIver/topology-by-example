---
name: 'Under $\mathsf{MA}(\aleph_1)$, $R_1$ $k_1$-spaces of countable spread are sequential'
kind: implication
hypotheses: [r1, countable-spread, k1-space]
conclusion: sequential
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.sequential
lean_proof: "@TopologyByExample.AlphaSpread.sequential X t h2 h3 (.inl h1) a1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$R_1$](../properties/r1.md) [$k_1$-space](../properties/k1-space.md)
of [countable spread](../properties/countable-spread.md)
is [sequential](../properties/sequential.md).

## Proof

Each compact subspace inherits $R_1$ and countable spread and is
therefore [first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
A sequentially closed set meets each compact subspace in a sequentially
closed, hence closed, subset of that subspace. The $k_1$ condition
makes the original set closed. $\blacksquare$
