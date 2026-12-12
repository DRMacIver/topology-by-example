---
value: false
status: lean
lean: TopologyByExample.OscillatoryGraph.not_homeomorphismFixedPointProperty
---
## Proof

For $r \in \mathbb{Q}$ define $T_r(x,g(x))=(x+r,g(x+r))$. The first
coordinate is continuous. At an irrational $x$, so is the second, since
$x+r$ is irrational and [$g$ is continuous there](results/continuity-points.md).

At $x=q_n$ choose $m$ with $q_m=q_n+r$. Write $h_j=g-a_js_j$.
Each [remainder $h_j$ is continuous at $q_j$](results/continuity-points.md).
Since $s_m(t+r)=s_n(t)$ even at $t=q_n$, we have
$$
g(t+r)=\frac{a_m}{a_n}\bigl(g(t)-h_n(t)\bigr)+h_m(t+r).
$$
On the graph, $g(t)$ is the second coordinate. Thus the right side is
continuous at $(q_n,g(q_n))$.

It follows that $T_r$ is continuous everywhere, with continuous inverse
$T_{-r}$. In particular $T_1$ is a homeomorphism without fixed points.
$\blacksquare$
