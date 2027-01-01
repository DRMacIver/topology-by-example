---
name: 'The partial transversal dichotomy in strategically $k$-Menger countably paracompact $R_1$ spaces with only countable compact subsets'
kind: implication
hypotheses: [r1, countably-paracompact, compact-sets-countable, strategically-k-menger]
conclusion: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.compact_network
lean_proof: "(TopologyByExample.Alpha.Transversal.CoversConvergence.compact_network (TopologyByExample.Alpha.Transversal.strategic_countablyParacompact h4) (.inl h1) (.inr (.inr (.inr h3)))).2"
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[$R_1$](../properties/r1.md) space
[with only countable compact subsets](../properties/compact-sets-countable.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

By [countable paracompactness and the game](transversal-compact-subspaces.md),
the compact subspaces cover convergence on countable sets.
The [compact subspace test for countable compact subspaces](transversal-compact-networks.md)
gives the partial dichotomy. $\blacksquare$
