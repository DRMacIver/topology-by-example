---
name: Closure need not preserve intersections
status: lean
lean: TopologyByExample.BookIntervals.closure_intersection_comparison
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
---
## Statement

For $L=(0,1/2)$ and $R=(1/2,1)$ in $\mathbb R$,
$$\overline{L\cap R}=\varnothing,\qquad
\overline L\cap\overline R=\{1/2\}.$$

## Proof

The intervals are disjoint, while their closures $[0,1/2]$ and $[1/2,1]$
have exactly the midpoint in common. $\blacksquare$
