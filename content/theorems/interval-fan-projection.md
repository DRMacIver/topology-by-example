---
name: Projecting maps into an interval fan onto one interval
kind: general
concerns:
  operators: [interval-fan]
  properties: [locally-path-connected, totally-path-disconnected]
status: lean
lean: TopologyByExample.IntervalFan.project_cont
---
## Statement

For $x\in X$ define $p_x\colon F(X)\to[0,1]$ on the
[interval fan](../operators/interval-fan.md) by $p_x(e_x(t))=t$,
and set $p_x=1$ elsewhere. Let $X$ be
[totally path disconnected](../properties/totally-path-disconnected.md)
and $Y$ [locally path connected](../properties/locally-path-connected.md).
If $f\colon Y\to F(X)$ is continuous, then $p_x\circ f$ is continuous.

## Proof

The height $h(e_z(t))=t$ is continuous by the tests defining the fan
topology. Wherever $f$ misses the apex, it
[locally stays on one interval](interval-fan-local-edge.md).
There $p_x\circ f$ locally equals either $h\circ f$ or the constant
$1$. At a point mapping to the apex, continuity follows from
$h\circ f\le p_x\circ f\le 1$ and $h(a)=1$. $\blacksquare$
