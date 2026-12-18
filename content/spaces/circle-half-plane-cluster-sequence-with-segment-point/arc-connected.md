---
value: true
status: lean
lean: TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.embeddedArcConnected
---
For any distinct $a, b \in E$, form an injective Euclidean-continuous path $p : I \to E$ as
follows: if $a, b \in H$, take the straight line segment; if $a, b \in S^1$, take an arc along
$S^1$; if one point lies in $H \setminus \{o\}$ and the other in $S^1 \setminus \{o\}$, concatenate
the straight segment to $o$ with an arc along $S^1$. Whenever $z \in p(I)$, $p$ enters $H$ along a
straight segment passing through $z = (3/2, 1)$, which meets the line $y = 0$ in at most one point;
hence $p(I) \cap B$ has at most one point.

Since $\tau$ is coarser than the Euclidean topology, $p$ is $\tau$-continuous. For any open
$V \subseteq I$ and $t \in V$, let $K = p(I \setminus V)$, which is Euclidean-closed, misses
$p(t)$, and meets $D$ finitely. Take $W = E \setminus (K \cup \{z\})$ if $p(t) \in D$,
$W = E \setminus (K \cup D)$ if $p(t) = z$ (then $B \setminus W = B \cap K \subseteq B \cap p(I)$
is finite), and $W = E \setminus (K \cup D \cup \{z\})$ otherwise. In every case $W \in \tau$,
$p(t) \in W$, and $p^{-1}(W) \subseteq V$, so $p$ is a topological embedding into $(E, \tau)$.
$\blacksquare$
