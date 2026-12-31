---
name: 'Pseudocompact images are closed in completely regular spaces with Gδ points'
kind: general
concerns:
  properties: [pseudocompact, completely-regular, gdelta-points]
status: lean
lean: TopologyByExample.LuzinResolution.closed_range
---
## Statement

Let $M$ be [pseudocompact](../properties/pseudocompact.md) and $Y$
[completely regular](../properties/completely-regular.md) with
[$G_\delta$ points](../properties/gdelta-points.md). Every continuous
map $f:M\to Y$ has closed image.

## Proof

For $y\notin f[M]$ write $\{y\}=\bigcap_n U_n$ with $U_n$ open.
Choose continuous $g_n:Y\to[0,1]$ vanishing at $y$ and equal to one
off $U_n$. The map $G=(g_n)_n$ into the countable cube then takes
the value $G(y)$ only at $y$.

For a compatible metric on the cube let $d(x)$ be the distance
from $G(x)$ to $G(y)$. On $M$ the continuous real function
$1/d(f(m))$ is bounded above by some $L$. Thus $f[M]$ lies in
the closed set $\{x:1\le Ld(x)\}$ missing $y$. $\blacksquare$
