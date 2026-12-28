---
name: Sequential compactness in compact $\Delta$-spaces and $\sigma$-discrete spaces
kind: general
concerns:
  properties: [compact, delta-set-space, sigma-discrete, sequentially-compact]
status: lean
lean: TopologyByExample.CompactRefinements.seqCompact
---
## Statement

Every [compact](../properties/compact.md) space which is either a
[$\Delta$-space](../properties/delta-set-space.md) or
[$\sigma$-discrete](../properties/sigma-discrete.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Given a sequence, take the closures of the ranges of all its
subsequences. The [closed refinement theorem](compact-discrete-covers-closed-refinements.md)
gives a subsequence and a point $x$ such that the closure of the
range of every further subsequence contains $x$. The chosen
subsequence converges to $x$, since otherwise it would have a
further subsequence outside some open neighbourhood of $x$.
$\blacksquare$
