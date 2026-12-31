---
name: 'Closed unions for $\alpha_2$'
kind: general
concerns:
  properties: [alpha-2]
  operators: [wedge]
status: lean
lean: TopologyByExample.Alpha.two_closed
---
## Statement

If $X=Y\cup Z$ where $Y$ and $Z$ are closed and both have
[$\alpha_2$](../properties/alpha-2.md), then $X$ has $\alpha_2$.

## Proof

Let $S_n$ be countably infinite sets converging to $x$. In each
piece take the infinite traces. If there are none, choose the empty
set there. Otherwise the piece contains $x$ by closedness. Apply
$\alpha_2$ to the infinite traces in that piece, repeating one of
them in place of each finite trace. The chosen set then meets every
infinite trace in an infinite set.

The union of the two choices converges to $x$, since each neighbourhood
misses only finitely many points of each choice. It is a subset of
$\bigcup_n S_n$ meeting each $S_n$ infinitely, as each $S_n$ has an
infinite trace on one piece or the other. $\blacksquare$
