---
name: 'Under $\mathsf{MA}(\aleph_1)$, $\omega$-bounded $k_1$-Hausdorff spaces of countable spread have $\alpha_1$'
kind: implication
hypotheses: [omega-bounded, k1-hausdorff, countable-spread]
conclusion: alpha-1
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.omega
lean_proof: "(@TopologyByExample.AlphaSpread.omega X t h3 (.inr h2) a1 h1).1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$\omega$-bounded](../properties/omega-bounded.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[countable spread](../properties/countable-spread.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Each compact subspace is Hausdorff and of countable spread, hence
[first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
Apply the [selection theorem for $\omega$-bounded spaces](alpha-omega-bounded-compact-selection.md).
$\blacksquare$
