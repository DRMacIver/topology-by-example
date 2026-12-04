---
value: true
status: lean
lean: TopologyByExample.KModifiedHewittBernsteinTPD.stronglyConnectedSpace
---
Let $f : (X, \tau_K) \to \mathbb{R}$ be continuous. First, for every $i \ne 0$, the corkscrew map $c_i : T \to (X, \tau_K)$ avoids $A$: its ordinary points have first coordinate $i \ne 0$, and its ends land in $X \setminus A$ by choice of $\Gamma$. Hence for any $\tau_K$-open set $U = V \cup (W \setminus A)$, we have $c_i^{-1}(U) = c_i^{-1}(V \cup W)$, which is open in $T$. Thus $c_i : T \to (X, \tau_K)$ is continuous whenever $i \ne 0$, so $f(c_i(a^+)) = f(c_i(a^-))$ for every $i \ne 0$.

For any two points $u, v \in X \setminus A$, let $i = \Gamma^{-1}(u, v)$. If $i \ne 0$, then $f(u) = f(c_i(a^+)) = f(c_i(a^-)) = f(v)$. If $i = 0$, pick a real number $r \notin \{0, u_1, v_1\}$ (where $u_1, v_1$ are the first coordinates of $u, v$) and set $w = (r, 0, (0, 0)) \in X \setminus A$; then $\Gamma^{-1}(u, w) \ne 0$ and $\Gamma^{-1}(w, v) \ne 0$, yielding $f(u) = f(w) = f(v)$. Therefore $f$ takes a single constant value $f(p_0)$ on all of $X \setminus A$.

Now let $z = (0, 0, b_n) \in A$. For each $k \in \mathbb{N}$, the nonempty open set $(B_\infty(b_n, 1/(k + 1)) \cap A_n) \setminus \{b_n\}$ in $\mathbb{R} \times (0, \infty)$ meets $B$ at a point $q_k \in B \setminus \{b_m : m \in \mathbb{N}\}$. Set $z_k = \varphi(q_k) \in X \setminus A$. Every $\tau_K$-open neighbourhood $U = V \cup (W \setminus A)$ of $z \in A$ satisfies $z \in V$, and since $q_k \to b_n$ in $L$ and $\varphi : L \to (X, \tau_0)$ is continuous, $z_k \in V \subseteq U$ for all sufficiently large $k$. Thus $z_k \to z$ in $(X, \tau_K)$, so $f(z) = \lim_{k \to \infty} f(z_k) = f(p_0)$. Hence $f$ is constant on $X$. $\blacksquare$
