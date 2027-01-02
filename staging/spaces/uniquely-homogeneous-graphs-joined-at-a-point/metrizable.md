---
value: true
status: lean
lean: TopologyByExample.SharpGraphs.JoinedGraph.metrizableSpace
---
Since $A_2$ and $A_3$ are [metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), so is [their sum](../../theorems/sum-metrizable.md) $A$. Let $d$ be a metric that induces the topology of $A$. By the continuity of [$\varphi$](results/height.md) the metric $\rho(x,y)=d(x,y)+|\varphi(x)-\varphi(y)|$ gives the same topology. Put $e(o,o)=0$ and
$$
e(x,y)=\min\big(\rho(x,y),\,\varphi(x)+\varphi(y)\big),\qquad e(x,o)=e(o,x)=\varphi(x)\qquad(x,y\in A).
$$

*The function $e$ is a metric.* It is symmetric, and $e(x,y)=0$ only for $x=y$ because $\varphi$ is positive. For the triangle inequality let $x,y,z\in A$. We use that $\varphi(x)\le\rho(x,y)+\varphi(y)$.

- If $e(x,y)=\rho(x,y)$ and $e(y,z)=\rho(y,z)$, then $e(x,z)\le\rho(x,z)\le e(x,y)+e(y,z)$.
- If $e(x,y)=\rho(x,y)$ and $e(y,z)=\varphi(y)+\varphi(z)$, then $e(x,z)\le\varphi(x)+\varphi(z)\le\rho(x,y)+\varphi(y)+\varphi(z)$. The case with $x$ and $z$ exchanged is the same.
- If $e(x,y)=\varphi(x)+\varphi(y)$ and $e(y,z)=\varphi(y)+\varphi(z)$, then $e(x,z)\le\varphi(x)+\varphi(z)\le e(x,y)+e(y,z)$.
- For the point $o$ we have $e(x,z)\le\varphi(x)+\varphi(z)=e(x,o)+e(o,z)$, and $e(x,o)=\varphi(x)\le e(x,y)+e(y,o)$, since $\varphi(x)$ is at most $\rho(x,y)+\varphi(y)$ and at most $\varphi(x)+2\varphi(y)$.

*The metric induces the topology.* The ball of radius $\varepsilon$ about $o$ is $\{o\}\cup\{x\in A:\varphi(x)<\varepsilon\}$. Let $x\in A$ and $0<\varepsilon\le\varphi(x)$. If $e(x,y)<\varepsilon$, then $y\neq o$ and $e(x,y)=\rho(x,y)$. So the balls of radius $\varepsilon$ about $x$
for $e$ and $\rho$ are equal. $\blacksquare$
