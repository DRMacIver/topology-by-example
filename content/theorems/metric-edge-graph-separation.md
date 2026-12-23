---
name: Separation and countable paracompactness of graphs with metric edges
kind: general
concerns:
  properties: [functionally-hausdorff, semiregular, countably-paracompact]
status: lean
lean: TopologyByExample.MetricGraph.transfer
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $K$ is connected, and consider the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md).

1. If $X$ is [Hausdorff](../properties/t2.md), then so is $G$.
2. If $X$ is a [functionally Hausdorff](../properties/functionally-hausdorff.md) $T_1$ space, then $G$ is functionally Hausdorff.
3. If $X$ is a [semiregular](../properties/semiregular.md) $T_1$ space, then $G$ is semiregular.
4. If $X$ is [countably paracompact](../properties/countably-paracompact.md), then so is $G$.

## Proof

Let $d$ be the metric of $K$ and let $D=d(p,q)$. No point $z$ satisfies both $d(z,p)<D/2$ and $d(z,q)<D/2$.

*Inner points.* Let $w=(i,z_0)$ be an inner point, and let $0<r\le\frac12\min(d(z_0,p),d(z_0,q))$. Put $u(i,z)=\max(0,r-d(z,z_0))$ for the inner points of $i$, and $u=0$ at all other points of $G$. Then $u$ vanishes on the tube $T(X\setminus\{a\},r)$ for each end $a$ of $i$, and more generally on $T(U,r)$ for every $U\subseteq X$ that does not contain both ends of $i$. If $X$ is $T_1$, every vertex has such an open neighbourhood $U$. So $u$ is continuous, with $u(w)>0$ and $u(y)=0$ for every vertex $y$ and every inner point $y$ of another edge. If $y=(i,z_1)$ with $z_1\ne z_0$, we choose $r\le d(z_1,z_0)$ and get $u(y)=0$ again. The sets $\{u\ge s\}$ with $0<s<r$ are closed neighbourhoods of $w$, and they are arbitrarily small as $r\to0$.

*1.* An inner point and any other point are separated by the preimages under $u$ of two disjoint open sets of real numbers. Let $x\ne y$ be vertices, with disjoint open neighbourhoods $U$ and $V$ in $X$. Then $T(U,D/2)$ and $T(V,D/2)$ are disjoint. Indeed, a common inner point $(i,z)$ would have one end in $U$ and the other in $V$, and so $z$ would have distance less than $D/2$ from both $p$ and $q$.

*2.* By the first step it suffices to separate two vertices $x\ne y$. Let $f\colon X\to[0,1]$ be continuous with $f(x)=0$ and $f(y)=1$. For an edge $i$ with ends $a$ and $b$ put
$$F(i,z)=(1-\lambda(z))f(a)+\lambda(z)f(b),\qquad \lambda(z)=\frac{d(z,p)}{d(z,p)+d(z,q)}.$$
This also gives $F=f$ on $X$. The function $F$ is continuous on the edges. Let $c$ be a vertex, let $\eta>0$, and let $U$ be an open neighbourhood of $c$ on which $|f-f(c)|<\eta$. If both ends of $i$ lie in $U$, then $|F(i,z)-f(c)|<\eta$ for all $z$. If $a\in U$ and $d(z,p)<\eta D$, then $\lambda(z)<\eta$ and $|F(i,z)-f(c)|<2\eta$. The same holds if $b\in U$ and $d(z,q)<\eta D$. So $|F-f(c)|<2\eta$ on $T(U,\eta D)$, and $F$ is continuous.

*3.* It suffices to find, for every point $w$ and every open $W\ni w$, an open set $O\ni w$ with $\operatorname{int}\overline O\subseteq W$. For an inner point this follows from the first step. Let $x$ be a vertex and $T(U,\varepsilon)\subseteq W$ with $U$ an open neighbourhood of $x$. As $X$ is semiregular, there is an open $V$ with $x\in V=\operatorname{int}\overline V\subseteq U$. Let $\delta=\frac12\min(\varepsilon,D)$ and $O=T(V,\delta)$.

If a vertex $y$ is not in $\overline V$, then the neighbourhood $T(X\setminus\overline V,D/2)$ of $y$ is disjoint from $O$, by the argument in 1. So the vertices in $\operatorname{int}\overline O$ form an open subset of $X$ contained in $\overline V$, and hence they lie in $V\subseteq U$. Let $(i,z)$ be an inner point in $\overline O$. Then both ends of $i$ lie in $V$, or the first end lies in $V$ and $d(z,p)\le\delta$, or the second end lies in $V$ and $d(z,q)\le\delta$, because these conditions define a closed set of inner points of $i$. Since $\delta<\varepsilon$, the point lies in $T(U,\varepsilon)$. So $\operatorname{int}\overline O\subseteq W$.

*4.* Let $\mathcal C$ be a countable open cover of $G$, and let $\mathcal V$ be a locally finite open refinement of its trace on $X$. For $V\in\mathcal V$ choose $C_V\in\mathcal C$ with $V\subseteq C_V$. The set $V'=C_V\cap T(V,D/4)$ is open, and $V'\cap X=V$. Let $Q$ be the union of the sets $V'$. It is an open set that contains $X$.

For an edge $i$ let $\mathcal P_i$ be a locally finite open cover of the metrizable space of its inner points that refines the trace of $\mathcal C$. Let $O_i$ be the set of inner points $(i,z)$ for which there is a point $(i,z')\notin Q$ with
$$d(z,z')<\tfrac12\min(d(z,p),d(z,q)).$$
This set is open and contains all inner points of $i$ outside $Q$. So the sets $V'$ and the sets $P\cap O_i$ with $i\in E$ and $P\in\mathcal P_i$ form an open cover of $G$ that refines $\mathcal C$. We show that it is locally finite.

An inner point of $i$ has a neighbourhood that meets finitely many members of $\mathcal P_i$ and no member of $\mathcal P_j$ for $j\ne i$. The set $V'$ contains inner points of $i$ only if an end of $i$ lies in $V$, and this holds for finitely many $V$.

Let $x$ be a vertex. Choose an open $U\ni x$ that meets only finitely many $V\in\mathcal V$, and $\varepsilon\le D/4$ with $T(U,\varepsilon)\subseteq Q$. If $T(U,\varepsilon/2)$ meets $V'$, then $U$ meets $V$. Otherwise, a common point would be an inner point $(i,z)$ with one end in $U$ and the other in $V$, and $z$ would have distance less than $D/2$ from both $p$ and $q$. Suppose that $T(U,\varepsilon/2)$ contains a point $(i,z)\in O_i$, and let $z'$ be as in the definition of $O_i$. If both ends of $i$ lie in $U$, then $(i,z')\in T(U,\varepsilon)$. If the first end lies in $U$ and $d(z,p)<\varepsilon/2$, then $d(z',p)<\varepsilon$, and again $(i,z')\in T(U,\varepsilon)$. The same holds for the second end. This contradicts $T(U,\varepsilon)\subseteq Q$. So $T(U,\varepsilon/2)$ meets only finitely many sets of the cover. $\blacksquare$
