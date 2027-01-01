---
name: 'The partial transversal dichotomy under $\mathsf{MA}(\aleph_1)$ in strategically $k$-Menger countably paracompact $k_1$-Hausdorff spaces of countable spread'
kind: implication
hypotheses: [k1-hausdorff, countably-paracompact, countable-spread, strategically-k-menger]
conclusion: partial-transversal-dichotomy
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.compact_spread
lean_proof: "(TopologyByExample.Alpha.Transversal.CoversConvergence.compact_spread (TopologyByExample.Alpha.Transversal.strategic_countablyParacompact h4) (.inr h1) a1).2"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [countably paracompact](../properties/countably-paracompact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space
[of countable spread](../properties/countable-spread.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

By [countable paracompactness and the game](transversal-compact-subspaces.md),
the compact subspaces cover convergence on countable sets.
The [compact subspace test for countable spread](transversal-compact-spread.md)
gives the partial dichotomy. $\blacksquare$
