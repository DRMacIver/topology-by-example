---
name: Countably many separating closed sets from a $G_\delta$ diagonal
kind: general
concerns:
  properties: [lindelof, gdelta-diagonal]
status: lean
lean: TopologyByExample.GDeltaSpace.closed_separating
---
## Statement

In a [Lindelöf](../properties/lindelof.md) space $X$ with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md), there is a
countable family of closed sets separating ordered pairs. For
$x\ne y$ some member contains $x$ and misses $y$.

## Proof

Write the diagonal as $\bigcap_n W_n$ with each $W_n$ open in $X^2$.
For each $n$, cover $X$ by open sets $U$ with $U\times U\subseteq W_n$,
using basic neighbourhoods of the diagonal points. Take a countable
subcover for each $n$ and collect all the complements of the chosen
sets. Given $x\ne y$, pick $n$ with $(x,y)\notin W_n$ and a chosen
$U$ at this stage containing $y$. Then $X\setminus U$ contains $x$
and misses $y$. $\blacksquare$
