---
name: 'Under $\mathsf{MA}(\aleph_1)$, $\omega$-bounded $R_1$ spaces of countable spread have $\alpha_1$'
kind: implication
hypotheses: [omega-bounded, r1, countable-spread]
conclusion: alpha-1
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.omega
lean_proof: "(@TopologyByExample.AlphaSpread.omega X t h3 (.inl h2) a1 h1).1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$\omega$-bounded](../properties/omega-bounded.md)
[$R_1$](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every compact subspace inherits $R_1$ and countable spread, so is
[first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
The [selection theorem for $\omega$-bounded spaces](alpha-omega-bounded-compact-selection.md)
gives $\alpha_1$. $\blacksquare$
