---
name: Closure need not preserve intersections
status: lean
lean: TopologyByExample.BookIntervals.closure_intersection_comparison
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
---
## Statement

For $L = (0, 1/2)$ and $R = (1/2, 1)$ in $\mathbb{R}$,
$$
\overline{L \cap R} = \emptyset,
\qquad
\overline{L} \cap \overline{R} = \{1/2\}.
$$

## Proof

The intervals $L$ and $R$ are disjoint, so $\overline{L \cap R} = \overline{\emptyset} = \emptyset$.
Their closures in $\mathbb{R}$ are $[0, 1/2]$ and $[1/2, 1]$, which have
exactly the midpoint $1/2$ in common. $\blacksquare$
