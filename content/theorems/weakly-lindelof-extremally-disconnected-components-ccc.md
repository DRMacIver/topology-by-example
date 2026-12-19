---
name: The countable chain condition for weakly Lindelöf extremally disconnected spaces with open components
kind: implication
hypotheses: [weakly-lindelof, extremally-disconnected, open-components]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.ccc_of_ed_components
lean_proof: "@TopologyByExample.WeaklyLindelofSpace.ccc_of_ed_components X t h1 h2 h3"
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[extremally disconnected](../properties/extremally-disconnected.md) space
with [open components](../properties/open-components.md) satisfies the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $\mathcal S$ be a pairwise disjoint family of nonempty open sets.
For each $x$ in the closure of their union, its open component meets
some $S\in\mathcal S$. The closure of $S$ is clopen and hence contains
the whole component. In particular $x\in\overline S$.

The [covering argument using countable tightness](weakly-lindelof-extremally-disconnected-tightness-ccc.md)
therefore applies with each $\mathcal T_x$ a singleton. $\blacksquare$
