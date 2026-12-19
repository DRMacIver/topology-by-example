---
value: false
status: lean
lean: TopologyByExample.SuspensionSpheres.ESP2Cyl.nonhomogeneous
---
If the cylinder were homogeneous, every point would have a Euclidean chart, since a cell of
maximal dimension in this finite CW-complex is open. Take such a chart centred at a point of
height zero, with image containing the closed unit ball.

The deformation $(y,t)\mapsto(y,\max(t,s))$ misses that point for every $s>0$. For sufficiently
small positive $s$, compactness keeps the image of the ball in the chart and its coordinate map
$F_s$ satisfies $\|F_s(x)-x\|<1$ throughout the ball. Brouwer's theorem applied to
$x\mapsto x-F_s(x)$ gives $F_s(x)=0$, a contradiction. $\blacksquare$
