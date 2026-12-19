---
name: Sequential compactness of countably compact hereditarily paracompact spaces
kind: implication
hypotheses: [countably-compact, hereditarily-paracompact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactSequenceTests.seqCompact_of_countablyCompact_hp
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Given a sequence in $X$, take the closure $F$ of its range. This closed
subspace is countably compact, and the range is a countable dense subset of $F$.
Hereditary paracompactness passes to $F$, so separability makes $F$
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
The subspace $F$ is therefore [compact](lindelof-countably-compact-implies-compact.md).
Every compact hereditarily Lindelöf space is
[sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).
The resulting subsequence converges in $F$ and hence in $X$. $\blacksquare$
