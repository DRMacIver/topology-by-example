---
name: 'Strict Fréchet selection under $\mathsf{MA}(\aleph_1)$ for hereditarily collectionwise normal $R_1$ spaces that are $\omega$-bounded with countable tightness'
kind: implication
hypotheses: [r1, hereditarily-collectionwise-normal, omega-bounded, countable-tightness]
conclusion: strictly-frechet-urysohn
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.bounded_selection
lean_proof: "(@TopologyByExample.AlphaSpread.bounded_selection X t h1 h2 a1 h3).2 h4"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [hereditarily collectionwise
normal](../properties/hereditarily-collectionwise-normal.md)
[$\omega$-bounded](../properties/omega-bounded.md)
[$R_1$](../properties/r1.md) space of
[countable tightness](../properties/countable-tightness.md) is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Every closed separable subspace is compact and first countable by the
[proof for $\alpha_1$](ma-aleph-one-collectionwise-omega-bounded-alpha-1.md).
Given countable tightness, this yields
[strict Fréchet selection](alpha-countable-closure-selection.md).
$\blacksquare$
