---
name: 'Every subspace of the midpoint axis has covering dimension at most one'
kind: general
concerns:
  properties: [dim-at-most-one, countable-dimensional, completely-normal]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.subdimension
---
## Statement

When the sites $E\subseteq(-1,1)$ satisfy the
[Luzin condition](luzin-resolution-sites.md), every subspace of
the [midpoint axis](resolved-prism-axis-fixed.md) has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Use the [zero-dimensional traces](resolved-prism-zero-dimensional-cover.md)
of the resolved prism, with just the two disjoint dense sets
$D_1=\mathbb Q+\sqrt 2$ and $D_2=\mathbb Q+2\sqrt 2$.
Neither contains zero. At $p_t$ the base coordinates are $(t,0,0)$,
and every free coordinate is zero. At least one of the $D_i$
misses $t$ as well, so $p_t$ belongs to the trace on which all
base coordinates and free values avoid $D_i$.

Every subspace of the axis is completely normal and
[hereditarily Lindelöf](resolved-prism-subspace-dimension.md).
Its two traces are therefore Lindelöf and zero-dimensional.
The [dimension bound for such covers](dimension-completely-normal-zero-dimensional-cover.md)
gives the result.
$\blacksquare$
