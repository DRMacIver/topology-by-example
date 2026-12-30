---
name: 'The local connectedness failures on a midpoint axis'
kind: general
concerns:
  properties: [locally-connected, connected]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.local_iff
---
## Statement

Suppose $E\subseteq(-1,1)$ satisfies the
[Luzin condition](luzin-resolution-sites.md), with uncountably many
sites in each nonempty open subinterval. A point $p_t$ of the
[midpoint axis](resolved-prism-axis-fixed.md) has a basis of connected
neighbourhoods exactly when $t\notin E$.

## Proof

At an ordinary position the lifts of short intervals about $t$ form
a neighbourhood basis by the [coordinate description](resolved-prism.md).
They are [connected](resolved-prism-midpoint-line.md).

Now fix $x\in E$. The open set $z_x<1$ contains $p_x$. Any
neighbourhood of $p_x$ contains a point $p_y$ with $y>x$,
since $z_x(p_y)=\sin(1/(y-x))$ has zeros arbitrarily close to $x$
from the right and all other coordinates are continuous in position
at $x$. A connected neighbourhood therefore contains every $p_t$
with $x<t<y$, by continuity and injectivity of the position function.
Some such $t$ has $z_x(p_t)=1$. This rules out any connected
neighbourhood within $z_x<1$.
$\blacksquare$
