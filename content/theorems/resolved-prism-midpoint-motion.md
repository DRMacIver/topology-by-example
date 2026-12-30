---
name: 'A vertical homotopy on the midpoint section'
kind: general
concerns:
  properties: [contractible, locally-contractible]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.continuous_push
---
## Statement

On the [midpoint section](resolved-prism-midpoint-section.md)
$M_E$ lift the vertical motion
$$
(t,u,v)\longmapsto (t,u,\max\{v,s^2\}),\qquad 0\le s\le1.
$$
The resulting map $H:[0,1]\times M_E\to M_E$ is continuous
and $|z_x(H(s,p))|\le |z_x(p)|$ for every $x\in E$.
At positive time the image lies at positive height.

## Proof

The motion respects the prism since height only increases.
For every fibre coordinate the numerator $u+g_x(t)$ stays fixed
while the denominator $v+|t-x|$ increases or stays fixed.
A zero denominator forces a zero numerator, and the value at the
midpoint is zero as well. This proves the absolute value bound.

The base coordinates are continuous. Where a denominator is
positive at the image, the corresponding coordinate is continuous
by division. A zero denominator at the image is possible only at
time zero with the starting point in $F_x$. At this point
$z_x(p)=0$, so the absolute value bound proves continuity there
as well. $\blacksquare$
