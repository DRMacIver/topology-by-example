---
name: A dimension bound for locally path connected metric spaces without circles
kind: general
concerns: {properties: [metrizable, second-countable, arc-connected, locally-path-connected, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.DendriteTheory.dimAtMostOne_of_noSimpleClosedCurve
---
## Statement

A nonempty [second countable](../properties/second-countable.md)
metric space which is [arc connected](../properties/arc-connected.md)
and [locally path connected](../properties/locally-path-connected.md)
and contains no [circle](../spaces/circle/index.md)
has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Fix a root $r$ and take a [continuous height](no-circle-arc-height.md)
$h$ with the uniform lower bound for leaving a neighbourhood of a
rooted arc. The height increases strictly on each arc starting at $r$.
Indeed, for a proper initial subarc take the neighbourhood omitting
the final point of the longer arc and apply the bound at the endpoint
of the shorter arc.

Fix $x$ and an open neighbourhood $U$ of $x$. The compact part of
$[r,x]$ outside $U$, if nonempty, has maximum height below $h(x)$,
so choose $t<h(x)$ with $[r,x]\subseteq V=U\cup\{h<t\}$. Let
$\delta$ be the bound for $V$ and take $\varepsilon>0$ such that
$2\varepsilon<\delta$ and $h(x)-\varepsilon>t$.

If $y$ belongs to the component of $x$ in the strip
$|h-h(x)|<\varepsilon$, then that component
[contains the arc](no-circle-connected-sets-contain-arcs.md) $[x,y]$.
This arc meets $[r,x]\cap[r,y]$, since the two closed arcs cover
$[x,y]$ and contain the respective endpoints. At a common point $w$
on $[x,y]$ we have $h(y)-h(w)<\delta$. Hence $y\in V$ and
$h(y)>t$ implies $y\in U$. The
[dimension criterion for height strips](dimension-level-components.md)
now applies. $\blacksquare$
