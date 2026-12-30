---
name: 'A space with points duplicated in compact open patches has countable extent exactly when the base and the space of extra points do'
kind: general
concerns:
  properties: [countable-extent]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.countable_extent
---
## Statement

Let $X$, $\pi:X\to M$, $i:P\to M$ and the copies $o[M]$, $e[P]$ be as in
[duplication in compact open patches](compact-open-patch-duplication.md). Then $X$ has
[countable extent](../properties/countable-extent.md) if and only if both $M$
and $P$ do.

## Proof

If $X$ has countable extent, then $P$ inherits it as a closed
subspace. The projection to $M$ is a
[continuous locally injective surjection](locally-injective-countable-extent-image.md),
so $M$ has countable extent too.

Conversely, if $A$ is closed discrete in $X$, its traces on
the two embedded copies are closed discrete in $M$ and $P$.
Thus $A$ is a union of two countable sets. $\blacksquare$
