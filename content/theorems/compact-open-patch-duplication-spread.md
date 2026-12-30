---
name: 'Countable spread under duplication in compact open patches'
kind: general
concerns:
  properties: [countable-spread]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.spread
---
## Statement

The space $X$ formed by
[duplication in compact open patches](compact-open-patch-duplication.md)
has [countable spread](../properties/countable-spread.md) if and
only if both $M$ and $P$ do.

## Proof

Countable spread passes to both embedded copies. Conversely,
split a discrete subset of $X$ into its ordinary and extra points.
These give discrete subsets of $M$ and $P$, respectively, so
each part is countable. $\blacksquare$
