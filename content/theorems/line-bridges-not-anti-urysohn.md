---
name: 'An old chart with at most one endpoint per bridge rules out the anti-Urysohn property'
kind: general
concerns:
  properties: [anti-urysohn]
status: lean
lean: TopologyByExample.LineBridges.Rows.not_anti
---
## Statement

Suppose a Hausdorff space $Y$ with
[line bridges](line-bridges-constant.md) contains an open copy
of $\mathbb R$ meeting at most one of the two marks of each
bridge. Then the enlarged space is not
[anti-Urysohn](../properties/anti-urysohn.md).

## Proof

Take the images of $(0,1)$ and $(2,3)$ under this open embedding.
Their closures in $Y$ are disjoint compact subsets of the same
chart. If a bridge were in both new closures, its marks would
have to [meet both old closures](line-bridges-not-superconnected.md).
This would put both marks inside the chart. $\blacksquare$
