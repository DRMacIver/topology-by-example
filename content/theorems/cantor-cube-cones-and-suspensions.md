---
name: Cones and suspensions of Cantor cubes
kind: general
status: lean
lean: TopologyByExample.CantorFan.properties
concerns:
  properties: [dyadic, path-connected, locally-connected]
---
## Statement

Let $J$ be an uncountable set and $B=\{0,1\}^J$ with the product topology. Let $w(t)=t$ for all $t\in[0,1]$, or $w(t)=t(1-t)$ for all $t\in[0,1]$. Let $X$ be the image of the map
$$f\colon B\times[0,1]\to[0,1]\times\mathbb R^J,\qquad f(b,t)=(t,w(t)b),$$
with the subspace topology. For $w(t)=t$ this is the *cone* over $B$, and for $w(t)=t(1-t)$ the *suspension* of $B$. Then $X$ is [dyadic](../properties/dyadic.md) and [path connected](../properties/path-connected.md), but not [locally connected](../properties/locally-connected.md).

## Proof

*Dyadic.* The map $f$ is continuous, and $X$ is Hausdorff. The interval $[0,1]$ is a [compact metrizable space, hence dyadic](compact-metrizable-implies-dyadic.md), so the [product](product-dyadic.md) $B\times[0,1]$ is dyadic. Its continuous image $X$ is compact and a continuous image of a Cantor cube.

*Path connected.* Since $w(0)=0$, the point $o=f(b,0)$ does not depend on $b$. The path $r\mapsto f(b,rt)$ joins $o$ to $f(b,t)$.

*Not locally connected.* Suppose that $X$ is locally connected. Let $U$ be the open set of points $(t,y)\in X$ with $w(t)\neq0$, and let $x=f(0,\frac12)$, where $0$ is the zero vector of $B$. Since $w(\frac12)\neq0$, there is a connected open set $V$ with $x\in V\subseteq U$. Let $i\in J$. Each $(t,y)\in U$ satisfies either $y_i=0$ or $y_i=w(t)$, and not both. So $U$ is the union of the disjoint sets $\{(t,y)\in U:y_i\neq w(t)\}$ and $\{(t,y)\in U:y_i\neq0\}$, which are open. The connected set $V$ meets the first one in $x$, so $y_i=0$ for all $(t,y)\in V$. This holds for every $i\in J$. Hence $f(b,\frac12)\in V$ only for $b=0$. The map $b\mapsto f(b,\frac12)$ is continuous, so $\{0\}$ is open in $B$. But $J$ is infinite, so every nonempty open subset of $\{0,1\}^J$ is infinite. This is a contradiction. $\blacksquare$
