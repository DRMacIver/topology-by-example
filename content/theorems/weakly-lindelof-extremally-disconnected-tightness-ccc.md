---
name: The countable chain condition from countable tightness in weakly Lindelöf extremally disconnected spaces
kind: implication
hypotheses: [weakly-lindelof, extremally-disconnected, countable-tightness]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.ccc_of_ed_tight
lean_proof: "@TopologyByExample.WeaklyLindelofSpace.ccc_of_ed_tight X t h1 h2 h3"
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[extremally disconnected](../properties/extremally-disconnected.md) space
of [countable tightness](../properties/countable-tightness.md) satisfies
the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $\mathcal S$ be a pairwise disjoint family of nonempty open sets and
put $A=\bigcup\mathcal S$. For each $x\in\overline A$, choose a countable
subset of $A$ with $x$ in its closure. Taking the member of $\mathcal S$
containing each chosen point gives a countable subfamily $\mathcal T_x$
with $x\in\overline{\bigcup\mathcal T_x}$.

These closures are open by extremal disconnectedness. Together with
$X\setminus\overline A$ they cover $X$. Select countably many members
of this cover with dense union. Each $S\in\mathcal S$ meets some selected
$\overline{\bigcup\mathcal T_x}$ and hence meets $\bigcup\mathcal T_x$
by openness. Disjointness gives $S\in\mathcal T_x$. Thus countably many
countable subfamilies exhaust $\mathcal S$. $\blacksquare$
