---
value: false
status: lean
lean: TopologyByExample.SuspendedWedgeGadgets.BS3Cyl.nonhomogeneous
---
The interior of a top-dimensional cell of this finite [CW-complex](cw-complex.md) is open. If the cylinder were homogeneous, a homeomorphism would carry a point of this cell to any chosen point at height zero. Take Euclidean coordinates centred there and a closed unit ball inside the chart.

For small $s>0$ the map $F_s(y,t)=(y,\max(t,s))$ sends this ball into the chart and moves each point by less than one in coordinates, by compactness and continuity at $s=0$. Thus $z\mapsto z-F_s(z)$ maps the closed ball into itself. A Brouwer fixed point gives $F_s(z)=0$ in the chart, impossible since $F_s$ misses height zero. $\blacksquare$
