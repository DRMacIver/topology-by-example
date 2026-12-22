---
value: true
status: lean
lean: instance
---
Let $x \ne y$ in $\Delta^\infty$, and choose $N \in \mathbb{N}$ with $x, y \in \Delta^N$. Define $\gamma : I \to \Delta^{N+1} \subseteq \Delta^\infty$ as the two-segment path along the cone over $\Delta^N$ with apex $z_{N+1}$:
$$\gamma(t) = (1 - 2t)x + 2t z_{N+1} \quad \text{for } t \in [0, 1/2], \qquad \gamma(t) = (2t - 1)y + (2 - 2t) z_{N+1} \quad \text{for } t \in [1/2, 1].$$
Then $\gamma$ is continuous into $\Delta^{N+1}$ (hence into $\Delta^\infty$) and injective (comparing the $z_{N+1}$-coordinate separates points on the same segment, and equal $z_{N+1}$-coordinates on opposite segments would force $x = y$).

To show that $\gamma$ is an embedding, let $u \subseteq I$ be open and fix $t \in u$. Set $K = \gamma(I \setminus u)$ and $Z = \{z_n : n \in \mathbb{N}\}$, and define $U = \Delta^\infty \setminus (K \cup (Z \setminus \{\gamma(t)\}))$. Since $I \setminus u$ is compact, $K$ is a compact subset of $\Delta^{N+1}$, so $K \cap \Delta^m$ is closed in $\Delta^m$ for every $m$; each $Z \cap \Delta^m$ is finite, so $U$ is weakly open. If $z_{m+1} \in U$, then $z_{m+1} = \gamma(t) \in \Delta^{N+1}$, so $m + 1 \le N + 1$; for every $s \in (0, 1)$, the $(N+1)$-st coordinate of $\gamma(s)$ is positive, so $\gamma(s) \notin \Delta^m$. Hence $\Delta^m \cap \gamma(I) \subseteq \{x, y\}$, and $\Delta^m \setminus U \subseteq (\Delta^m \cap \gamma(I)) \cup (\Delta^m \cap Z)$ is finite. Thus $U$ is open, $\gamma(t) \in U$, and $\gamma^{-1}(U) \subseteq u$. Taking the union over $t \in u$ gives an open set whose preimage under $\gamma$ is $u$. $\blacksquare$
