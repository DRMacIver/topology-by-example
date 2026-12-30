---
name: 'A space with points duplicated in compact open patches has countable spread exactly when the base and the space of extra points do'
kind: general
concerns:
  properties: [countable-spread]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.spread
---
## Statement

Let $X$, $\pi:X\to M$, $i:P\to M$ and the copies $o[M]$, $e[P]$ be as in
[duplication in compact open patches](compact-open-patch-duplication.md). Then $X$ has
[countable spread](../properties/countable-spread.md) if and only if both $M$
and $P$ do.

## Proof

Countable spread passes to both embedded copies. Conversely,
split a discrete subset of $X$ into its ordinary and extra points.
These give discrete subsets of $M$ and $P$, respectively, so
each part is countable. $\blacksquare$
