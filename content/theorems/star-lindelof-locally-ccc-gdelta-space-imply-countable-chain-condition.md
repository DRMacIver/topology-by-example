---
name: 'The local chain condition in star-Lindelöf $G_\delta$ spaces'
kind: implication
hypotheses: [gdelta-space, locally-ccc, star-lindelof]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.StarCover.StarLindelof.ccc_of_locallyCCC
---
## Statement

A [star-Lindelöf](../properties/star-lindelof.md)
[$G_\delta$ space](../properties/gdelta-space.md) satisfying the
[local countable chain condition](../properties/locally-ccc.md) satisfies
the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $\mathcal B$ be a family of pairwise disjoint nonempty open sets.
Each point has a neighbourhood $V$ satisfying the countable chain
condition. The members of $\mathcal B$ meeting $V$ have distinct,
pairwise disjoint nonempty open traces on $V$, so there are only
countably many of them.

Thus $\mathcal B$ has a
[countable subfamily with the same union](star-lindelof-gdelta-space-locally-countable-subfamily.md).
Disjointness forces this subfamily to be all of $\mathcal B$.
$\blacksquare$
