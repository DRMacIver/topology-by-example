---
name: Contracting maps into an interval fan
kind: general
concerns:
  operators: [interval-fan]
  properties: [locally-path-connected, totally-path-disconnected]
status: lean
lean: TopologyByExample.IntervalFan.nullhomotopic
---
## Statement

Let $X$ be [totally path disconnected](../properties/totally-path-disconnected.md)
and $Y$ [locally path connected](../properties/locally-path-connected.md).
Every continuous $f$ from $Y$ to the
[interval fan](../operators/interval-fan.md) $F(X)$ is nullhomotopic.

## Proof

Slide each image point towards the apex $a$, using
$$
H(s,y)=e_x(\max\{s,t\}) \quad\text{when } f(y)=e_x(t),
\qquad H(s,y)=a \quad\text{when } f(y)=a.
$$
At time zero this gives $f$, and at time one it is constant.
Where $f$ misses $a$ the [interval label is locally constant](interval-fan-local-edge.md),
and the height varies continuously. Thus $H$ is continuous there.

Let $U$ be open about $a$. Retain $a$ and just those $(x,t)$ with
$t>0$ for which the whole segment $e_x([t,1])$ lies in $U$. The
resulting $V$ is open. Its trace on the base is empty. On an interval
$e_x$, its complement has trace $\{0\}$ together with the projection
onto the first coordinate of
$$
\{(t,s)\in[0,1]^2:e_x(\max\{s,t\})\notin U\}.
$$
This set is compact, so its projection is closed. Now $H$ maps
$[0,1]\times f^{-1}(V)$ into $U$, proving continuity also over
$f^{-1}(\{a\})$. $\blacksquare$
