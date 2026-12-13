---
value: true
status: lean
lean: TopologyByExample.HomeoGroups.SineOrbits.closed_finitelyManyOrbits
---
On the graph over $(0,1)$ one may move any point to any other by reparametrizing a compact subarc and extending by the identity, as for the [topologist's sine curve](../topologists-sine-curve/finitely-many-orbits.md). The right endpoint contributes at most one more orbit.

To move points of the limit segment, take an increasing homeomorphism $e$ of $\mathbb R$ fixing $-2,-1,\sin 1,1$. On each interval between consecutive extrema of sine define $\phi$ by
$$\sin\phi(t)=e(\sin t),$$
requiring $\phi(t)$ to stay in that interval. Each restriction is an increasing homeomorphism fixing the endpoints, so these maps fit together into a homeomorphism of $\mathbb R$ fixing $1$. Set $H(x)=1/\phi(1/x)$ for $0<x\leq1$, and $H(x)=x$ elsewhere. This gives an increasing homeomorphism since $\phi(t)\to\infty$ as $t\to\infty$. The plane homeomorphism $(x,y)\mapsto(H(x),e(y))$ preserves the graph and acts on the limit segment by $e$.

Piecewise linear choices of $e$ act transitively on each interval between consecutive marked heights. The marked heights and these intervals therefore account for the limit segment in finitely many pieces. $\blacksquare$
