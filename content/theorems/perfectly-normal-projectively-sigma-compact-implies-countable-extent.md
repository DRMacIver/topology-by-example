---
name: Countable extent for perfectly normal projectively σ-compact spaces
kind: implication
hypotheses: [perfectly-normal, projectively-sigma-compact]
conclusion: countable-extent
status: lean
lean: TopologyByExample.ProjectivelySigmaCompact.extent_perfect
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md)
[projectively σ-compact](../properties/projectively-sigma-compact.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-gdelta-normal.md) is projectively σ-compact.
Hence it is [countable](projectively-sigma-compact-discrete-implies-countable.md). $\blacksquare$
