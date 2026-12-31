---
value: false
status: lean
lean: TopologyByExample.AttachedDispersionFan.not_cozeroComplemented
---
Write $p$ for the apex of the Knaster–Kuratowski fan $K$, $p_0 = (p, 0)$ for the base apex, and $p_1 = (p, 1)$ for the attached open point. Using the Euclidean metric $d$ on $K$ and the continuous retraction $r : A \to K$ defined above, the continuous function $g(x, i) = d(r(x, i), p)$ vanishes precisely on $\{p_0, p_1\}$, so $U = A \setminus \{p_0, p_1\}$ is a cozero set.

Suppose $V = f^{-1}(\mathbb{R} \setminus \{0\})$ is a cozero set (for some continuous $f : A \to \mathbb{R}$) disjoint from $U$ such that $U \cup V$ is dense in $A$. Because $\{p_1\}$ is open in $A$ and disjoint from $U$, density forces $p_1 \in V$, so $f(p_1) \neq 0$. Since every open neighbourhood of $p_0$ contains $p_1$, continuity of $f$ gives $f(p_0) = f(p_1) \neq 0$ (any open neighbourhood of $f(p_0)$ pulls back to an open neighbourhood of $p_0$, hence contains $f(p_1)$, and $\mathbb{R}$ is Hausdorff). Thus $p_0 \in V$.

Now consider the preimage of $V$ under the embedding $\iota(x) = (x, 0)$ of $K$ into $A$. Since $V$ is disjoint from $U$, we have $\iota^{-1}(V) = \{p\}$, showing that $\{p\}$ is open in $K$. Because $\{p\}$ is also closed, $K$ is [connected](../knaster-kuratowski-fan/connected.md), and $K$ contains a point distinct from $p$ (such as $(1/3, 0)$), this is a contradiction. $\blacksquare$
