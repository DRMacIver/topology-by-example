---
name: The network and its homeomorphisms
order: 1
status: lean
lean: TopologyByExample.CayleyStoneCech.network
---
## Statement

The network $X$ is metrizable, separable and connected, but not compact. Its homeomorphisms are the identity and the map that exchanges the edge with source $1$ and the edge with source $s$ for every label, and preserves the coordinates in $K$. The second map
exchanges the vertices $1$ and $s$ and fixes the vertex $o$.

## Proof

*The topology.* The vertices are the points with $w=0$, and the first map distinguishes them. Off the vertices $w>0$, so the second map determines the edge. Then $q(x)$ is the quotient of the third value and $w$. So the three maps are jointly injective. They have values in metric spaces,
and $X$ is metrizable. Each edge is a continuous image of $K$, since only finitely many entries vary on it. By compactness it is an embedded copy of the separable space $K$. There are only countably many edges, so $X$ is separable. The edges are connected, and the edges with source $1$ have targets $s$ and $o$. Hence $X$ is connected. By
connectedness each edge has a point with $w=\frac12$. The images of these points in the uniform cube have pairwise distance $\frac12$. There are infinitely many edges, so $X$ is not compact.

*Open edges.* An *open edge* is an edge without its two vertices. It is open in $X$, because it consists of the points where the corresponding entry of the second map is positive. It is also connected. Indeed, the roots of the trees of $K$ lie in the part of the base square with positive first
coordinate. This part and the trees form a connected dense subset of $K$ that contains neither $p(t)$ nor $p(0)$.

*The vertices are exactly the points without a compact neighbourhood.* Points of open edges have compact neighbourhoods. Let $v$ be a vertex with a compact neighbourhood $C$. By the first map there is an open set $O$ with $v\in O\subseteq\overline O\subseteq C$ such that $\overline O$ contains no other vertex. The
frontier of $O$ is compact and contains no vertex, so it is covered by the disjoint open edges, and finitely many of them suffice. But every vertex belongs to infinitely many edges. Each of them is connected and contains another vertex, so it meets the frontier of $O$. This is a contradiction.

*Homeomorphisms.* Let $h$ be a homeomorphism of $X$. It maps the set of vertices onto itself. So it permutes the components of the complement, which are the open edges, and their closures, which are the edges. Therefore $h$ maps each edge $e$ onto an edge $e'$. Both are copies of $K$, and $K$ is [rigid](../../rigid-square/rigid.md). So
$h$ preserves the coordinates in $K$ of the points of $e$. Let $(v,j)$ be the label of $e$ and $t$ its number. The source of $e$ has the coordinate $p(t)$, and its image is a vertex of $e'$ with the same coordinate. Since $t\neq0$ and different labels have different numbers, $e'$ has the label $(v,j)$, and $h$ maps the
source of $e$ to the source of $e'$.

Only $1$ and $s$ are sources. So $h(1)=g$ for some $g\in G$. Each edge with source $1$ goes to the edge with source $g$ and the same label. Its target $v$ goes to $T_g(v)$. So $h=T_g$ on $V$, and $h$ maps every edge to the edge with the same label whose source is given by $T_g$. So $h$ is determined by $g$. Conversely,
for each $g\in G$ this map is a homeomorphism, since it permutes the entries of the first two maps and does not change the third. $\blacksquare$
