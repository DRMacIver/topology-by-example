---
value: false
status: lean
lean: TopologyByExample.AcyclicProductGadgets.KSP3Cyl.nonhomogeneous
---
An open cell of highest dimension in this finite CW-complex is open in the whole space, since the other cells form a closed subcomplex. If the cylinder were homogeneous, every point would therefore have a Euclidean neighbourhood.

Centre such a chart at a point of $Y \times \{0\}$ and take a closed ball about the origin inside the chart. For small $s>0$ the map $(y,t) \mapsto (y,\max(t,s))$ takes the ball into the chart and in coordinates differs uniformly from the identity by less than the radius, by compactness. Writing $F_s$ for this coordinate map, Brouwer's theorem gives a fixed point of $x \mapsto x-F_s(x)$ on the ball. Thus $F_s$ hits the origin, although the original map misses the entire bottom of the cylinder. $\blacksquare$
