---
value: true
status: lean
lean: TopologyByExample.CircleHalfPlaneCluster.Space.embeddedArcConnected
---
Let $a, b \in E$ be distinct. Any two points of $H$ are joined by a straight line segment in $H$,
any two points of $S^1$ are joined by an arc along $S^1$, and a point of $H \setminus \{o\}$ and a
point of $S^1 \setminus \{o\}$ are joined by concatenating the straight segment to $o$ with an arc
along $S^1$; in each case we obtain an injective continuous path $p : I \to E$ in the Euclidean
topology.

Since $\tau$ is coarser than the Euclidean topology, $p$ is $\tau$-continuous. To see that $p$ is
a topological embedding into $(E, \tau)$, let $V \subseteq I$ be open and $t \in V$. The set
$K = p(I \setminus V)$ is compact in $E$, hence Euclidean-closed, does not contain $p(t)$, and
meets the $1$-separated set $D$ in only finitely many points. If $p(t) \in D$, put
$W = E \setminus K$; then $W \in \tau$ because $D \setminus W = D \cap K$ is finite. If
$p(t) \notin D$, put $W = E \setminus (K \cup D)$; then $W \in \tau$ because $W$ misses $D$. In
either case $p(t) \in W$ and $p^{-1}(W) \subseteq V$. Taking the union over $t \in V$ shows that
$V$ is the preimage of a $\tau$-open set. $\blacksquare$
