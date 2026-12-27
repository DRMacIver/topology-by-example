---
name: The homotopy type of a punctured radial sublevel
kind: general
concerns:
  properties: [contractible]
status: lean
lean: TopologyByExample.UnstablePoint.Radial.ballEquiv
---
## Statement

Suppose $X$ admits a [radial scaling](radial-instantaneous-avoidance.md)
with centre $a$, radius $r$ and scaling map $S$. For every $\delta>0$
the inclusion
$$
\{x:0<r(x)<\delta\}\longrightarrow X\setminus\{a\}
$$
is a homotopy equivalence.

## Proof

Use the homotopy
$$
H(x,t)=S\left(x,\frac{\delta}{\delta+t r(x)}\right)
$$
on the punctured space. It begins at the identity, never increases the
radius, and at time one takes every point to radius strictly less than
$\delta$. The last map is a homotopy inverse to the inclusion. The same
homotopy restricts to the punctured sublevel, giving the homotopy for
the other composite. $\blacksquare$
