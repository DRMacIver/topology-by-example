---
value: false
status: lean
lean: TopologyByExample.Scatter.Double.not_realcompact
---
The label $h$ is constant on $F_0$ and on $F_1$, so it induces a continuous map
$f:Z\to\mathbb R$ with $f\circ q=h$. We apply the theorem on
[images of the scattered rank space](../scattered-rank/results/escaping-predictions.md)
with $t=2$. Let $f(y)=2$. Then $y=q(a)$ for a single point $a$ of $X$. The set
$$W=\{x:r(x)\le r(a),\ h(x)\notin\{0,1\}\}$$
is open. Indeed $h$ is continuous, and each point $x$ has an open neighbourhood of points of
rank at most $r(x)$, given by a tag with input $X$ and centre $x$. Since $W$ misses the collapsed
fibres, it is the preimage of $q(W)$. So $q(W)$ is an open neighbourhood of $y$, and all points of
its preimage have rank at most $r(a)$. Hence $Z$ is not realcompact. $\blacksquare$
