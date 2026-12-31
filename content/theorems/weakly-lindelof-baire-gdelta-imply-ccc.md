---
name: Weakly Lindelöf Baire spaces with all closed sets $G_\delta$ satisfy the countable chain condition
kind: implication
hypotheses: [weakly-lindelof, baire, gdelta-space]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.BaireWeakLindelof.ccc
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md)
[Baire](../properties/baire.md) [Gδ space](../properties/gdelta-space.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The union of a disjoint family of nonempty open sets is open and
therefore $F_\sigma$. Apply the [disjoint family lemma](weakly-lindelof-baire-disjoint-fsigma.md). $\blacksquare$
