---
name: A continuous height with a uniform lower bound for leaving a rooted arc neighbourhood
kind: general
concerns: {properties: [metrizable, second-countable, locally-path-connected, arc-connected], spaces: [circle]}
status: lean
lean: TopologyByExample.DendriteTheory.exists_arc_height
---
## Statement

Let $X$ be a [second countable](../properties/second-countable.md)
metric space, [locally path connected](../properties/locally-path-connected.md)
and [arc connected](../properties/arc-connected.md), without a
[circle](../spaces/circle/index.md). Fix $r\in X$.
Write $[x,y]$ for the [unique arc](no-circle-unique-arcs.md) joining
distinct $x,y$ and $[x,x]=\{x\}$.

There is a continuous $h:X\to\mathbb R$ such that for each $x$ and
each open $V$ containing $[r,x]$ there is a $\delta>0$ satisfying
$$
 h(y)-h(w)\ge\delta
 \qquad(y\notin V,\ w\in[r,x]\cap[r,y]).
$$

## Proof

Take [continuous functions](countable-compact-separators.md)
$g_n:X\to[0,1]$ separating each compact set from the complement of
each open neighbourhood. Put
$$
 m_n(x)=\max_{z\in[r,x]}g_n(z),\qquad
 h(x)=\sum_{n\ge0}2^{-n}m_n(x).
$$
Since [connected sets contain their arcs](no-circle-connected-sets-contain-arcs.md),
$[r,y]\subseteq[r,x]\cup[x,y]$. If $x,y$ lie in a connected open
set on which $g_n$ has oscillation less than $\varepsilon$, the arc
$[x,y]$ lies there too. Hence $m_n(y)\le m_n(x)+\varepsilon$, and
the reverse bound holds by symmetry. This proves continuity of each
$m_n$ and uniform convergence gives continuity of $h$.

Choose $g_n$ vanishing on $[r,x]$ and equal to one outside $V$.
For the indicated $w,y$ we have $[r,w]\subseteq[r,x]\cap[r,y]$.
Thus $m_n(w)=0$ and $m_n(y)=1$, while $m_j(w)\le m_j(y)$ for
every $j$. Take $\delta=2^{-n}$. $\blacksquare$
