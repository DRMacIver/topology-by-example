---
name: 'No pseudointersection for the vertical tails'
order: 6
when: [grid]
status: lean
lean: TopologyByExample.Canjar.RowLarge.not_ppoint
---
## Statement

An ultrafilter $p$ containing the iterated cofinite filter cannot
be a $P$-point.

## Proof

Each tail $[n,\infty)\times\mathbb N$ belongs to $p$. A
pseudointersection of the tails has finite intersection with each
vertical line. Its complement therefore belongs to $p$, ruling out
a pseudointersection in $p$. $\blacksquare$
