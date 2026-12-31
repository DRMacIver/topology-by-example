---
name: 'Pointwise separation from a closed set in a countably paracompact W-space'
kind: general
concerns:
  properties: [w-space, countably-paracompact]
status: lean
lean: TopologyByExample.WSpace.separate_countably_paracompact
---
## Statement

Let $F$ be closed in a [countably paracompact](../properties/countably-paracompact.md)
[$W$-space](../properties/w-space.md). If $x$ can be separated by
disjoint open neighbourhoods from each point of $F$, then $x$ and
$F$ have disjoint open neighbourhoods.

## Proof

Suppose otherwise. By the [shrinking obstruction](w-space-shrinking-obstruction.md)
there are decreasing sets $B_n$ eventually inside every neighbourhood
of $x$, with $A_n=F\cap\overline{B_n}$ nonempty. The closed sets
$A_n$ have empty intersection. For $y\in F$, take disjoint open
neighbourhoods of $x$ and $y$. The one at $x$ eventually contains
$B_n$, so the one at $y$ eventually misses $\overline{B_n}$.

By [countable paracompactness](countably-paracompact-decreasing-closed-sets.md)
take open $G_n\supseteq A_n$ whose closures have empty intersection.
Choose $i$ with $x\notin\overline{G_i}$ and then $n\ge i$ with
$B_n\subseteq X\setminus\overline{G_i}$. Thus $\overline{B_n}$
misses $G_i$, contradicting $\varnothing\ne A_n\subseteq A_i\subseteq G_i$. $\blacksquare$
