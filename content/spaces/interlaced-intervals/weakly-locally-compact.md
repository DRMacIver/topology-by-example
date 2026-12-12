---
value: false
status: lean
lean: TopologyByExample.PolishInterlace.not_weaklyLocallyCompact
---
Suppose a compact neighbourhood $C$ of $0$ contains $S\cap(-\varepsilon,\varepsilon)$.
Choose $b\in K$ with $0<b<\varepsilon$, then a point $a$ of an open
block with $0<a<b$, using the [alternation of the blocks](index.md).

Let $F$ consist of $0$ and the closed intervals $[3r_n,5r_n]$.
It is compact since the intervals converge to $0$. The nonempty compact
set $C\cap F\cap[a,b]$ has a largest point $x$. But $F$ misses the
positive part of $K$, so $x<b$ and $x$ lies in an open block. A slightly
larger point in the same block still lies below $b$ and therefore
belongs to $C\cap F\cap[a,b]$, a contradiction. $\blacksquare$
