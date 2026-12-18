---
value: true
status: lean
lean: TopologyByExample.PengWuBernstein.connected
lean_proof: "TopologyByExample.PengWuBernstein.connected.toPreconnectedSpace"
---
Suppose $X = (U \cap X) \cup (V \cap X)$ is a separation of $X$ by open sets $U, V \subseteq M$
with $U \cap V \cap X = \emptyset$. Since $X$ is dense in $M$, we have $U \cap V = \emptyset$, so
$F = M \setminus (U \cup V)$ is closed in $M$ and disjoint from $X$. Picking $u \in U \cap X$ and
$v \in V \cap X$, choose a coordinate $k \in \mathbb{N}$ of the $\mathbb{R}^{\mathbb{N}}$ factor
and consider the continuum of paths $t \mapsto (1 - t)u + tv + 4t(1 - t)r e_k$ ($r \in \mathbb{R}$),
which meet only at their endpoints $u$ and $v$. By connectedness of $[0, 1]$ each path meets $F$
at an interior point, giving $|F| = \mathfrak{c}$; by construction $X$ must meet $F$, a
contradiction. $\blacksquare$
