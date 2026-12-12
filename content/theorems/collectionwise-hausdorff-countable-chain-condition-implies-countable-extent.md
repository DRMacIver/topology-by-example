---
name: Collectionwise Hausdorff spaces with the countable chain condition have countable extent
kind: implication
hypotheses: [collectionwise-hausdorff, countable-chain-condition]
conclusion: countable-extent
status: lean
lean: TopologyByExample.countableExtent_of_collectionwiseHausdorff
---
## Statement

Collectionwise Hausdorff spaces with the countable chain condition have countable extent.

## Proof

A closed discrete subset $D$ has pairwise disjoint open neighbourhoods of its points. These form a family of nonempty disjoint open sets of cardinality $|D|$, which must be countable. $\blacksquare$
