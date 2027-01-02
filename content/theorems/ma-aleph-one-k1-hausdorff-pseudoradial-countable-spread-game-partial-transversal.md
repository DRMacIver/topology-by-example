---
name: 'The partial transversal dichotomy under $\mathsf{MA}(\aleph_1)$ in strategically $k$-Menger pseudoradial $k_1$-Hausdorff spaces of countable spread'
kind: implication
hypotheses: [k1-hausdorff, pseudoradial, countable-spread, strategically-k-menger]
conclusion: partial-transversal-dichotomy
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.compact_spread
lean_proof: "(TopologyByExample.Alpha.Transversal.CoversConvergence.compact_spread (TopologyByExample.Alpha.Transversal.strategic_compact h4 (TopologyByExample.CoverGames.StrategicBounds.of_pseudoradial h4)) (.inr h1) a1).2"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [pseudoradial](../properties/pseudoradial.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space
[of countable spread](../properties/countable-spread.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

By the [compact bound in the pseudoradial case](compact-bounds-strategic-pseudoradial.md),
every subset relatively compact in the cover sense lies in a compact
set. Thus the compact subspaces
[cover convergence on countable sets](transversal-game-compact-bounds.md).
The [compact subspace test for countable spread](transversal-compact-spread.md)
gives the partial dichotomy. $\blacksquare$
