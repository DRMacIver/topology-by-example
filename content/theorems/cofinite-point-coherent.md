---
name: Coherence of a cofinite-point extension implies coherence of the space
kind: transfer
operator: cofinite-point
clauses:
  - [~result.coherent, arg1.coherent]
status: lean
lean: TopologyByExample.CofinitePoint.reflectCoherentSpace
---
## Statement

If the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$
is [coherent](../properties/coherent.md), then so is $X$.

## Proof

Compact saturated subsets of $X$ remain compact and saturated in the
extension. Indeed, each is the intersection of its open neighbourhoods
in $X$, all of which are open in the extension, including $X$ itself.
Thus the intersection of two such subsets is compact in the extension
and hence in $X$. $\blacksquare$
