---
value: true
status: lean
lean: TopologyByExample.SolomonScattered.completelyRegularSpace
sources:
- {source: solomon-1976-scattered, locator: "Claim 2, p. 239"}
---
Every point other than the apex has a clopen neighbourhood basis. For an isolated
point this consists of its singleton. For a middle point, its basic neighbourhoods
are closed because distinct supports meet only finitely and each support is
bounded above below $1$. Their characteristic functions separate these points
from closed sets.

Extend the coordinate function by $f(o)=1$. It is continuous: each support converges
cofinitely to the coordinate of its middle point, and the apex neighbourhoods are
final intervals of coordinates. If a closed set $C$ misses $o$, some $t<1$ satisfies
$f(x)\le t$ for every $x\in C$. The continuous function
$$x\longmapsto\max\!\left(0,\min\!\left(1,\frac{1-f(x)}{1-t}\right)\right)$$
is zero at $o$ and one on $C$. $\blacksquare$
