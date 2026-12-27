---
name: "Real images of compact-bounded scattered spaces"
kind: implication
hypotheses: [compact-bounded, scattered]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CompactBoundedSpace.of_scattered
---
## Statement

Every [compact-bounded](../properties/compact-bounded.md)
[scattered](../properties/scattered.md) space is
[functionally countable](../properties/functionally-countable.md).

## Proof

Compact subspaces are still scattered and hence
[functionally countable](sigma-compact-scattered-implies-functionally-countable.md).
Apply the [compact subspace test](compact-bounded-functionally-countable.md). $\blacksquare$
