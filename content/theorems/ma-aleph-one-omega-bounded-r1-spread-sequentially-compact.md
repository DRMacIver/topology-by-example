---
name: 'Sequential compactness of $\omega$-bounded $R_1$ spaces of countable spread under $\mathsf{MA}(\aleph_1)$'
kind: implication
hypotheses: [omega-bounded, r1, countable-spread]
conclusion: sequentially-compact
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.omega
lean_proof: "(@TopologyByExample.AlphaSpread.omega X t h3 (.inl h2) a1 h1).2.1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$\omega$-bounded](../properties/omega-bounded.md)
[$R_1$](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

The closure of the range of any sequence is compact and inherits
$R_1$ and countable spread. It is therefore
[first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
This gives a [convergent subsequence](alpha-omega-bounded-compact-selection.md).
$\blacksquare$
