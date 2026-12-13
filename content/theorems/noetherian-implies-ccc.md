---
name: Every Noetherian space satisfies the countable chain condition
kind: implication
hypotheses: [noetherian]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.countableChainCondition_of_noetherian
---
## Statement

Every [Noetherian](../properties/noetherian.md) space satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Given a pairwise disjoint family $\mathcal{U}$ of nonempty open sets, its union is compact (since the space is Noetherian), so a finite subfamily covers the union; by disjointness and nonemptiness, $\mathcal{U}$ itself is finite, hence countable. $\blacksquare$
