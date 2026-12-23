---
name: Webs over the coherent sheet are not semiregular
kind: general
concerns:
  properties: [semiregular]
status: lean
lean: TopologyByExample.CoherentSheet.Web.not_semiregularSpace
---
## Statement

Let $X$ be the [coherent sheet](../spaces/coherent-sheet/index.md), let $E$ be the [web](coherent-sheet-web.md) on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) is not [semiregular](../properties/semiregular.md).

## Proof

Let $R$ be the set of all points $e_\alpha$. It is closed in $X$, and $T(X\setminus R,1)$ is an open neighbourhood of $\infty$ in $G$. Suppose that $G$ is semiregular. Then there is an open set $U\ni\infty$ with $\operatorname{int}\overline U=U\subseteq T(X\setminus R,1)$. Choose an open set $V\ni\infty$ in $X$ and $\varepsilon>0$ with $T(V,\varepsilon)\subseteq U$. By the theorem on [closures of neighbourhoods of the apex](../spaces/coherent-sheet/results/closures-of-apex-neighbourhoods.md) the closure of $V$ in $X$ contains a nonempty open set $W$ that contains a point $e_\alpha$.

We show that $T(W,\varepsilon)\subseteq\overline U$. The vertices in $T(W,\varepsilon)$ lie in $W\subseteq\overline V$, and $V\subseteq U$. Let $(i,z)\in T(W,\varepsilon)$ be an inner point. The ends of $i$ are isolated points of $X$. An isolated point that lies in $W\subseteq\overline V$ belongs to $V$. So the conditions that put $(i,z)$ into $T(W,\varepsilon)$ also put it into $T(V,\varepsilon)$, and $(i,z)\in U$.

The set $T(W,\varepsilon)$ is open, and so it is contained in $\operatorname{int}\overline U=U$. Hence $e_\alpha\in U\subseteq T(X\setminus R,1)$. This is a contradiction, since the vertices in this tube are the points of $X\setminus R$. $\blacksquare$
