---
name: 'Sequential compactness of hereditarily collectionwise normal $\omega$-bounded $R_1$ spaces under $\mathsf{MA}(\aleph_1)$'
kind: implication
hypotheses: [r1, hereditarily-collectionwise-normal, omega-bounded]
conclusion: sequentially-compact
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.bounded_seqCompact
lean_proof: "@TopologyByExample.AlphaSpread.bounded_seqCompact X t h1 h2 a1 h3"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
[$\omega$-bounded](../properties/omega-bounded.md)
[$R_1$](../properties/r1.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

The closure of the range of a sequence is a closed separable subspace.
It is compact and first countable by the
[argument for $\alpha_1$](ma-aleph-one-collectionwise-omega-bounded-alpha-1.md).
In this closure the closures of the successive tails of the sequence
have a common point. A decreasing local base there gives a subsequence
converging to that point. $\blacksquare$
