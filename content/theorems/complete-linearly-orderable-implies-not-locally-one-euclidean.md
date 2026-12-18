---
name: A complete linear order cannot be locally 1-Euclidean
kind: implication
hypotheses: [complete-linearly-orderable]
conclusion: ~locally-one-euclidean
status: lean
lean: TopologyByExample.completeLinearOrder_not_line
---
## Statement

A [completely linearly orderable](../properties/complete-linearly-orderable.md)
space cannot be [locally $1$-Euclidean](../properties/locally-one-euclidean.md).

## Proof

In a compatible complete linear order let $p$ be the least element.
If there were a real chart at $p$, its inverse on a closed interval
$[a,b]$ about the coordinate $t$ of $p$, with $a<t<b$, would be
continuous and injective.

Such a map is strictly increasing or strictly decreasing by the
intermediate value property. Indeed, for any three points in order,
the middle image must be strictly between the other two. Otherwise
the intermediate value property on one of the two subintervals
would repeat the image of an endpoint. Thus one endpoint of
$[a,b]$ would map below $p$, a contradiction. $\blacksquare$
