---
name: A square of uncountable tightness from matched pairs
kind: general
concerns:
  properties: [countable-tightness]
status: lean
lean: TopologyByExample.FrechetGap.IsGap.square
---
## Statement

The square of the [wedge defined by the three gap conditions](gap-wedge-paired-test.md)
fails [countable tightness](../properties/countable-tightness.md).

## Proof

In the paired test take $e$ and $F$ to be the identities on $X$
and $X^2$. Let $g$ return the first coordinate of its second argument
and $k$ the second coordinate. Deleting a singleton preserves the
neighbourhood tests, so $X$ and $X^2$ are $T_1$. The tip pair is
distinct from every matched pair. This gives the required exclusion
from each singleton closure. $\blacksquare$
