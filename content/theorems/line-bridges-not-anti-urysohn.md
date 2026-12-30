---
name: 'An open line meeting at most one mark of each bridge rules out the anti-Urysohn property'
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
chart, so no point of $Y$ lies in both. A bridge in the closure of a
set $A\subseteq Y$ has a mark in the closure of $A$ in $Y$. Otherwise
neighbourhoods of its two marks missing $A$, together with the bridge,
form a neighbourhood of the bridge missing $A$. If a bridge were in both
new closures, it would thus have a mark in each of the two disjoint old
closures, so both marks would lie in the chart. $\blacksquare$
