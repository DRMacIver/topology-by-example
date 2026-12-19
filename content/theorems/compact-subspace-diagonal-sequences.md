---
name: Sequential compactness of compact subspaces from a $G_\delta$ diagonal
kind: general
concerns:
  properties: [gdelta-diagonal, compact, sequentially-compact]
status: lean
lean: TopologyByExample.CompactSequenceTests.seqCompact_of_diagonal
---
## Statement

In a space with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md),
every [compact](../properties/compact.md) subspace is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Each compact subspace has a
[countable network](compact-subspace-diagonal-network.md), so it is
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
A compact hereditarily Lindelöf space is
[sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).
$\blacksquare$
