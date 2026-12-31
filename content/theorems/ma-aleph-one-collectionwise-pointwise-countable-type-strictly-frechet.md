---
name: 'Strict Fréchet selection under $\mathsf{MA}(\aleph_1)$ for hereditarily collectionwise normal $R_1$ spaces of pointwise countable type with countable tightness'
kind: implication
hypotheses: [r1, hereditarily-collectionwise-normal, pointwise-countable-type, countable-tightness]
conclusion: strictly-frechet-urysohn
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.type_selection
lean_proof: "(@TopologyByExample.AlphaSpread.type_selection X t h1 h2 a1 h3).2 h4"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
[$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
and [countable tightness](../properties/countable-tightness.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

The [proof for $\alpha_1$](ma-aleph-one-collectionwise-pointwise-countable-type-alpha-1.md)
shows that every closed separable subspace is first countable. By
countable tightness the
[closed separable selection criterion](alpha-countable-closure-selection.md)
now gives strict Fréchet selection. $\blacksquare$
