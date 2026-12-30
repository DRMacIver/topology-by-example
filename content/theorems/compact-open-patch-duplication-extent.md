---
name: 'Countable extent under duplication in compact open patches'
kind: general
concerns:
  properties: [countable-extent]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.countable_extent
---
## Statement

The space $X$ formed by
[duplication in compact open patches](compact-open-patch-duplication.md)
has [countable extent](../properties/countable-extent.md) if and
only if both $M$ and $P$ do.

## Proof

If $X$ has countable extent, then $P$ inherits it as a closed
subspace. The projection to $M$ is a
[continuous locally injective surjection](locally-injective-countable-extent-image.md),
so $M$ has countable extent too.

Conversely, if $A$ is closed discrete in $X$, its traces on
the two embedded copies are closed discrete in $M$ and $P$.
Thus $A$ is a union of two countable sets. $\blacksquare$
