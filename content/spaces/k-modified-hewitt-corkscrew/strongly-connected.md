---
value: true
status: lean
lean: TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
---
Let $f : (X, \tau_K) \to \mathbb{R}$ be continuous. We show first that $f$ is constant on $X \setminus A$, and then on $X$.

*Continuity of off-zero copies.* For any $i \ne 0$, the image of $c_i : T \to X$ is disjoint from $A$: the ends map into $X \setminus A$ by the choice of $\Gamma$, and every ordinary point $(i, k, y)$ has first coordinate $i \ne 0$. Hence for every $\tau_K$-open set $U = V \cup (W \setminus A)$, $c_i^{-1}(U) = c_i^{-1}(V \cup W)$ is open in $T$, so $c_i : T \to (X, \tau_K)$ is continuous.

*Constancy on $X \setminus A$.* Let $u, v \in X \setminus A$, and set $i = \Gamma^{-1}(u, v)$. If $i \ne 0$, then $f \circ c_i : T \to \mathbb{R}$ is continuous, and since every continuous real-valued function on the Bernstein–Niemytzki corkscrew [takes the same value at both ends](../bernstein-niemytzki-corkscrew/results/ideal-values.md), $f(u) = f(c_i(a^+)) = f(c_i(a^-)) = f(v)$. If $i = 0$, choose $r \in \mathbb{R}$ different from $0$ and from the first coordinates of $u$ and $v$, and set $w = (r, 0, (0, 0)) \in X \setminus A$. Because $\Gamma$ is bijective and $w \notin \{u, v\}$, both $\Gamma^{-1}(u, w)$ and $\Gamma^{-1}(w, v)$ are nonzero, yielding $f(u) = f(w) = f(v)$.

*Extension to $A$.* Fix $z = \varphi(1/(n + 2), 2) \in A$. For each $k \in \mathbb{N}$, set $a_k = \varphi(1/(n + 2), 2 + 1/(k + 1))$. Since its second plane coordinate exceeds $2$, each $a_k$ lies in $X \setminus A$, so $f(a_k) = f(p_0)$. Every $\tau_K$-open neighbourhood $U = V \cup (W \setminus A)$ of $z$ satisfies $z \in V$ (as $z \in A$), and because $a_k \to z$ in $(X, \tau_0)$ we have $a_k \in V \subseteq U$ for all sufficiently large $k$. Thus $a_k \to z$ in $(X, \tau_K)$, so $f(z) = \lim_{k \to \infty} f(a_k) = f(p_0)$. Therefore $f$ is constant on $X$. $\blacksquare$
