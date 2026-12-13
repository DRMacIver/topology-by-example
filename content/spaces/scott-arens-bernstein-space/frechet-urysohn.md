---
value: false
status: lean
lean: TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.not_frechetUrysohnSpace
---
## Proof

Since Scott's modified Arens square $X$ is first countable with no isolated points, choose distinct points $x_0, w \in X$ and an injective sequence $z_n \to x_0$ in $X \setminus \{x_0, w\}$. Let $A$ be the union of the open edges from $z_n$ to $w$. Then $x_0 \in \overline{A}$ because every neighbourhood of $x_0$ contains some $z_n$ and hence a collar on the edge $(z_n, w)$. Yet any sequence in $A$ converging to $x_0$ can visit each edge $(z_n, w)$ only finitely often, so choosing collar radii on $(z_n, w)$ smaller than the finitely many points visited produces an open neighbourhood of $x_0$ disjoint from the sequence. $\blacksquare$
