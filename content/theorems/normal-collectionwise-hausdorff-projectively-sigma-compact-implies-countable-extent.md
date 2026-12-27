---
name: Countable extent for normal collectionwise Hausdorff projectively σ-compact spaces
kind: implication
hypotheses: [normal, collectionwise-hausdorff, projectively-sigma-compact]
conclusion: countable-extent
status: lean
lean: TopologyByExample.ProjectivelySigmaCompact.extent_collectionwise
---
## Statement

Every [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[projectively σ-compact](../properties/projectively-sigma-compact.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-discrete-normal-collectionwise-hausdorff.md) is projectively σ-compact.
Hence it is [countable](projectively-sigma-compact-discrete-implies-countable.md). $\blacksquare$
