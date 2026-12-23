---
name: Weak networks of rigid squares are paracompact
kind: general
status: lean
lean: TopologyByExample.Cayley.Plan.paracompact
concerns:
  properties: [paracompact]
  spaces: [rigid-square]
---
## Statement

Let $K$ be the [rigid square](../spaces/rigid-square/index.md) and write $p(t)=(0,t)\in K$ for $t\in[0,1]$. Let $V$ and $E$ be sets. Give each $e\in E$ a source $s(e)\in V$, a target $t(e)\in V$ different from $s(e)$, and a height $h(e)\in(0,1]$, in such a way that every $v\in V$ is the source or target of infinitely many $e\in E$. Take a copy $K_e$ of $K$ for each $e\in E$, called an *edge*. For every $v\in V$ identify to one point, the *vertex* $v$, all points $p(h(e))$ of edges with $s(e)=v$ and all points $p(0)$ of edges with $t(e)=v$. Let $N$ be the resulting set with the weak topology: a subset of $N$ is open if its intersection with each edge is open in that copy of $K$.

The space $N$ is [paracompact](../properties/paracompact.md).

## Proof

Let $\mathcal U$ be an open cover of $N$. The proof combines small neighbourhoods of the vertices with finite covers of what remains of each edge.

*Stars.* Fix a compatible metric $d$ on $K$, which is [metrizable](../spaces/rigid-square/metrizable.md). For a point $x$ of the edge $e$ put
$$u_e(x)=\frac{d(x,p(h(e)))}{d(x,p(h(e)))+d(x,p(0))}.$$
This is a continuous function with value $0$ exactly at the source and $1$ exactly at the target. Let the star $S_v$ of a vertex $v$ consist of the points $x$ of edges $e$ with $s(e)=v$ and $u_e(x)<\frac12$, or with $t(e)=v$ and $u_e(x)>\frac12$. It contains $v$, it meets only the edges with an end at $v$, and it is open in the weak topology. Different vertices have disjoint stars.

*Neighbourhoods of the vertices.* The network $N$ is a [closed continuous image](weak-square-network-gluing.md) of a disjoint sum of copies of $K$. The sum is metrizable, hence [perfectly normal](metrizable-implies-perfectly-normal.md), and so $N$ is [perfectly normal](closed-image-perfectly-normal.md), in particular normal. Points are closed in $N$, because they are closed in every edge. For each vertex $v$ choose $U_v\in\mathcal U$ containing $v$ and put $W_v=U_v\cap S_v$. By normality there are open sets $A_v$ and $D_v$ with
$$v\in D_v\subseteq\overline{D_v}\subseteq A_v\subseteq\overline{A_v}\subseteq W_v.$$

*The rest of an edge.* For an edge $e$ let $R_e$ be the set of its points outside $\bigcup_v A_v$. It is a closed subset of a [compact](../spaces/rigid-square/compact.md) edge, so it is compact. It contains no vertex. Let $G_e$ be the set of points of $e$ that are not ends of $e$ and not in $\overline{D_{s(e)}}\cup\overline{D_{t(e)}}$. The set of points of $e$ other than its ends is open in $N$, since it is disjoint from the other edges, so $G_e$ is open in $N$. It contains $R_e$. Hence $R_e$ is covered by a finite family $\mathcal G_e$ of sets $U\cap G_e$ with $U\in\mathcal U$.

*The refinement.* Let $\mathcal R$ consist of all $W_v$ with $v\in V$ and of the members of $\mathcal G_e$ for all $e\in E$. These sets are open and each lies in a member of $\mathcal U$. A point of some $A_v$ lies in $W_v$, and any other point lies in some $R_e$, so $\mathcal R$ covers $N$. It remains to show that $\mathcal R$ is locally finite.

A point that is not a vertex has as a neighbourhood the set of points of some edge $e$ other than its ends. This set meets $W_v$ only if $v$ is one of the two ends of $e$, and it meets no member of $\mathcal G_f$ with $f\ne e$. So it meets only finitely many members of $\mathcal R$.

For a vertex $v$ take the neighbourhood $D_v\subseteq S_v$. It meets no $W_w$ with $w\ne v$, because the stars are disjoint. Suppose that it meets a member of $\mathcal G_e$. Then $S_v$ meets the edge $e$, so $v$ is an end of $e$. But then $G_e$ is disjoint from $D_v$, a contradiction. So $D_v$ meets only one member of $\mathcal R$. $\blacksquare$
