---
name: 'Deleting the axis and countably many further points'
kind: general
concerns:
  properties: [path-connected, has-cut-point, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.LuzinResolution.pathConnected_compl
---
## Statement

In any [resolved prism](resolved-prism.md), delete an arbitrary
subset of the axis $\{v=0\}$ and any countable set of other points.
The remainder is [path connected](../properties/path-connected.md)
and contains more than one point.

## Proof

Choose $b\in(0,1)$ different from the heights of the deleted points.
The level $v=b$ is intact. It projects homeomorphically onto a
rectangle in the prism.

Fix a surviving point $p$ of height $v_0\ne b$. Choose an initial
slope $a$ equal to $u(p)/v_0$ if $v_0>0$, to $z_x(p)$ if
$p\in F_x$, and to zero at an ordinary axis point.
For each $c\in(0,1)$ start at $p$, keep $t$ fixed and use the lift of
$$
v_s=(1-s)v_0+sb,\qquad
u_s=v_s((1-s)a+sc),\qquad 0<s\le 1.
$$
The lift is continuous for positive time. At the starting point
the projection converges correctly and, if $p\in F_x$, the
coordinate $z_x$ tends to $a=z_x(p)$.

Two such paths with different $c$ are disjoint after leaving $p$.
Height recovers the time, and $u_s/v_s$ then recovers $c$.
Positive times have positive height, so only countably many choices
of $c$ can hit any deleted point. Some path therefore reaches
the intact level. Connect endpoints within that rectangle.
$\blacksquare$
