---
name: 'Sequentiality of hereditarily collectionwise normal $R_1$ $k_1$-spaces of countable tightness under $\mathsf{MA}(\aleph_1)$'
kind: implication
hypotheses: [r1, hereditarily-collectionwise-normal, k1-space, countable-tightness]
conclusion: sequential
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.sequential_of_collectionwise
lean_proof: "@TopologyByExample.AlphaSpread.sequential_of_collectionwise X t h1 h2 h3 h4 a1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
[$R_1$](../properties/r1.md) [$k_1$-space](../properties/k1-space.md)
of [countable tightness](../properties/countable-tightness.md)
is [sequential](../properties/sequential.md).

## Proof

Each compact subspace inherits hereditary collectionwise normality,
$R_1$ and countable tightness. It is $\omega$-bounded since closed
subsets of compact spaces are compact. Hence it is
[strictly Fréchet–Urysohn](ma-aleph-one-collectionwise-omega-bounded-strictly-frechet.md).
A sequentially closed subset of the given space therefore meets
each compact subspace in a relatively closed set. The $k_1$ condition
makes the subset closed. $\blacksquare$
