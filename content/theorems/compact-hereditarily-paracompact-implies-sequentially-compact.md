---
name: Sequential compactness of compact hereditarily paracompact spaces
kind: implication
hypotheses: [compact, hereditarily-paracompact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactSequenceTests.seqCompact_of_compact_hp
---
## Statement

Every [compact](../properties/compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Given a sequence in $X$, take the closure $F$ of its range. This closed
subspace is compact, and the range is a countable dense subset of $F$.
Hereditary paracompactness passes to $F$, so separability makes $F$
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
Every compact hereditarily Lindelöf space is
[sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).
The resulting subsequence converges in $F$ and hence in $X$. $\blacksquare$
