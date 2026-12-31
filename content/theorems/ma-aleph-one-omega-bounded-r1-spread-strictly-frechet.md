---
name: 'Strict Fréchet selection in $\omega$-bounded $R_1$ spaces of countable spread and tightness under $\mathsf{MA}(\aleph_1)$'
kind: implication
hypotheses: [omega-bounded, r1, countable-spread, countable-tightness]
conclusion: strictly-frechet-urysohn
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.omega
lean_proof: "(@TopologyByExample.AlphaSpread.omega X t h3 (.inl h2) a1 h1).2.2 h4"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$\omega$-bounded](../properties/omega-bounded.md)
[$R_1$](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md)
and [countable tightness](../properties/countable-tightness.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Every compact subspace inherits $R_1$ and countable spread, so is
[first
countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
Given countable tightness, the
[selection theorem for $\omega$-bounded
spaces](alpha-omega-bounded-compact-selection.md)
gives strict Fréchet selection. $\blacksquare$
