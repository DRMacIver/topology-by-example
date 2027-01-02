---
property: metrizable
value: true
status: lean
lean: TopologyByExample.SharpGraphs.PrimeGraphSum.metrizableSpace
lean_proof: 'TopologyByExample.SharpGraphs.PrimeGraphSum.metrizableSpace L'
---
The topology of each $A_p$ is given by a [metric](../../quadratic-transversal-graphs/values/metrizable.md), which can be chosen to be bounded by $1$. Giving points of different summands the distance $1$ extends
these metrics to a metric $d$ on $X$. For the triangle inequality
$d(x,z)\le d(x,y)+d(y,z)$ let $x,y,z$ not all belong to one summand. Then $d(x,y)=1$ or $d(y,z)=1$, while $d(x,z)\le1$. A ball of radius at most $1$ about a point is contained in the summand of this point. So this
metric $d$ induces the topology of the disjoint sum. $\blacksquare$
