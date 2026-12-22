---
value: true
status: lean
lean: TopologyByExample.CircleLineHalfPlaneCluster.Space.embeddedArcConnected
---
Any two distinct points $a, b \in E$ are joined by an injective Euclidean-continuous path
$p : I \to E$ obtained by concatenating straight segments in $H$ and $L$ with arcs along the
circles $C_n$: two points of $H$, of $L$, or of the same $C_n$ are joined within that piece; a
point of $C_n \setminus \{p_n\}$ is joined to $L$ via $p_n$; a point of $H \setminus \{o\}$ is
joined to $G_\infty$ via $o$; and points of distinct circles $C_n, C_m$ are joined via $p_n$, the
segment of $L$ from $p_n$ to $p_m$, and an arc in $C_m$.

Since $\tau$ is coarser than the Euclidean topology, $p$ is $\tau$-continuous. For any open
$V \subseteq I$ and $t \in V$, the set $K = p(I \setminus V)$ is compact in $E$, hence
Euclidean-closed, misses $p(t)$, and meets the $1$-separated set $D$ in only finitely many points.
Taking $W = E \setminus K$ if $p(t) \in D$ and $W = E \setminus (K \cup D)$ if $p(t) \notin D$
gives a $\tau$-open set $W \ni p(t)$ with $p^{-1}(W) \subseteq V$. Thus $p$ is a topological
embedding into $(E, \tau)$. $\blacksquare$
