---
value: false
status: lean
lean: TopologyByExample.TorontoRows.not_compactOpenHomeoGroup
---
Every transposition $\tau = (a\ b)$ of two points in $X$ is a self-homeomorphism: for any nonempty open set $U \subseteq X$, we have $X \setminus \tau^{-1}(U) = \tau(X \setminus U) \subseteq (X \setminus U) \cup \{a, b\}$, which is row-finite. Furthermore, every row $D_r$ is compact (any nonempty open set contains all but finitely many points of $D_r$), and every compact subset $K \subseteq X$ meets only finitely many rows (if $K$ contained points $g_0, g_1, \dots$ in pairwise distinct rows, the open sets $U_n = X \setminus \{g_{n+k} : k \ge 0\}$ would cover $K$ with no finite subcover).

Suppose for a contradiction that $\operatorname{Homeo}(X)$ with the compact-open topology is a topological group, so inversion $h \mapsto h^{-1}$ is continuous. Pick $p_0 \in D_0$. Since $K_0 = D_1$ is compact and $U_0 = X \setminus \{p_0\}$ is open, the set
$$W = \{h \in \operatorname{Homeo}(X) : h^{-1}(K_0) \subseteq U_0\}$$
is open and contains $\operatorname{id}_X$. Therefore $W$ contains a basic compact-open neighbourhood
$$N = \bigcap_{i=1}^m \{h \in \operatorname{Homeo}(X) : h(K_i) \subseteq U_i\}$$
of $\operatorname{id}_X$, with each $K_i$ compact and each $U_i$ open (if $m = 0$, $N = \operatorname{Homeo}(X)$ and $B = \emptyset$ below).

Let $B = \bigcup \{X \setminus U_i : 1 \le i \le m,\ U_i \neq \emptyset\}$; then $B$ is row-finite. Pick $y \in D_1 \setminus B$. Since each $K_i$ meets only finitely many rows, pick a row index $r \notin \{0, 1\}$ meeting no $K_i$, and pick $z \in D_r \setminus B$. Let $h$ be the product of the two transpositions $(y\ z) \circ (p_0\ z)$, which is a self-homeomorphism of $X$ sending $p_0 \mapsto y$, $y \mapsto z$, and fixing every point outside $\{p_0, y, z\}$.

For each $i$ and each $x \in K_i$, since $\operatorname{id}_X \in N$ we have $x \in U_i$, so $U_i$ is nonempty and hence $y, z \in U_i$. Also $x \neq z$ because $K_i$ misses row $D_r$. Whether $x = p_0$, $x = y$, or $x \notin \{p_0, y, z\}$, we have $h(x) \in U_i$. Hence $h \in N \subseteq W$, which forces $p_0 = h^{-1}(y) \in h^{-1}(K_0) \subseteq U_0 = X \setminus \{p_0\}$, a contradiction. $\blacksquare$
