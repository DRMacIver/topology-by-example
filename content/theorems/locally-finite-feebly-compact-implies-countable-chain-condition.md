---
name: Locally finite feebly compact spaces satisfy the countable chain condition
kind: implication
hypotheses: [locally-finite, feebly-compact]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.FeeblyCompactSpace.ccc
---
## Statement

Every [locally finite](../properties/locally-finite.md)
[feebly compact](../properties/feebly-compact.md) space satisfies the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $\mathcal U$ be a pairwise disjoint family of nonempty open sets.
Each point has a finite neighbourhood, which meets only finitely many members
of $\mathcal U$ by disjointness.
The [local finiteness theorem](feebly-compact-locally-finite.md) therefore makes
$\mathcal U$ finite. $\blacksquare$
