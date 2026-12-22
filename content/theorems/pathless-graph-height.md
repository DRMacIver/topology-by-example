---
name: Heights on pathless edges
kind: general
status: lean
lean: TopologyByExample.PathlessGraph.height_tubes
concerns:
  operators: [pathless-graph]
---
## Statement

Let $d$ be the metric of the [sine continuum network](../spaces/sine-continuum-network/index.md) $E$ given by the maximum norm of $\mathbb R\times C(K)$, and let $p$ and $q$ be the points of $E$ at which the edges of the [graph with pathless edges](../operators/pathless-graph.md) $P_G(X)$ are attached. For a point $z$ of an edge, that is, of a copy of $E\setminus\{p,q\}$, let
$$h(z)=\frac1{d(z,q)}-\frac1{d(z,p)}.$$
The *height* $h$ is continuous on each edge and takes all real values there.

For $U\subseteq X$ and $r\in\mathbb R$ let the tube $T(U,r)$ consist of the vertices in $U$ and of all points $z$ of edges from $a$ to $b$ such that $a,b\in U$, or $a\in U$ and $h(z)<-r$, or $b\in U$ and $h(z)>r$. The tubes $T(U,r)$ with $U$ an open neighbourhood of $x$ in $X$ and $r>0$ form a neighbourhood base at the vertex $x$.

## Proof

The function $h$ is continuous on $E\setminus\{p,q\}$. For $c\in\mathbb R$ let
$$g_c(z)=d(z,p)-d(z,q)-c\,d(z,p)\,d(z,q)\qquad(z\in E).$$
This function is continuous with $g_c(p)<0<g_c(q)$. If $z\ne p,q$, then $g_c(z)=(h(z)-c)\,d(z,p)\,d(z,q)$, so $g_c(z)$ has the same sign as $h(z)-c$. Since [$E$ is connected](../spaces/sine-continuum-network/connected.md), $g_c$ has a zero $z$. It is different from $p$ and $q$, and $h(z)=c$.

*Tubes are neighbourhoods.* Let $U$ be open and $r>0$. The open sets $P=\{g_{-r}<0\}$ and $Q=\{g_r>0\}$ contain $p$ and $q$. For $z\ne p,q$ we have $z\in P$ if and only if $h(z)<-r$, and $z\in Q$ if and only if $h(z)>r$. So $T(U,r)$ is the tube given by $U$, $P$ and $Q$ in the definition of the topology. It is open, and it is a neighbourhood of each vertex in $U$.

*They form a base.* Let $P$ and $Q$ be neighbourhoods of $p$ and $q$ in $E$. Choose $\varepsilon>0$ such that $P$ and $Q$ contain the $\varepsilon$-balls around $p$ and $q$, and let $r=1/\varepsilon$. If $h(z)<-r$, then $1/d(z,p)>r$ and so $z\in P$. If $h(z)>r$, then $z\in Q$ in the same way. So $T(U,r)$ is contained in the tube given by $U$, $P$ and $Q$. $\blacksquare$
