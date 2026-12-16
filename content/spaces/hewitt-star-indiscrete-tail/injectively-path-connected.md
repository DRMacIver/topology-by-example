---
value: false
status: lean
lean: TopologyByExample.HewittStarIndiscreteTail.not_injectivelyPathConnectedSpace
---
Suppose for contradiction that there is an injective continuous path $\gamma : [0, 1] \to X$ from $\iota(0)$ to $\omega$.

For any open set $U \subseteq I$ with $1 \notin U$, define an increasing sequence of subsets $G_n(U) \subseteq H$ inductively by $G_0(U) = \iota(U)$ and
$$G_{n+1}(U) = G_n(U) \cup \bigcup \{c_i(T \setminus \{a^-\}) : i \in J,\ x_i \in G_n(U)\},$$
and let $W(U) = \bigcup_{n=0}^{\infty} G_n(U)$. Because $1 \notin U$, no stage contains $\iota(1)$, so $\iota^{-1}(W(U)) = U$ and for each $i \in J$ the preimage $c_i^{-1}(W(U))$ is either $T \setminus \{a^-\}$ (if $x_i \in W(U)$) or $\emptyset$ (if $x_i \notin W(U)$). Hence $W(U)$ is open in $H$. By induction on $n$, disjoint subsets $U, V \subseteq I \setminus \{1\}$ have disjoint grown sets $W(U)$ and $W(V)$. Moreover, because no corkscrew end is attached to $\iota(0)$, we have $W(\{0\}) = \{\iota(0)\}$.

Let $U_0 = [0, \tfrac{1}{2}) \subseteq I$, put $W = W(U_0)$, and set $O = p^{-1}(W)$, which is an open neighbourhood in $X$ of both $\iota(0)$ and $\omega$. Every point $y \in W$ has a unique root $r(y) \in U_0$ obtained by following the parent chain $c_i(k, q) \mapsto x_i$ finitely many steps down to $\iota(U_0)$.

Since $\gamma(0) = \iota(0) \in O$ and $\gamma(1) = \omega \in O$, continuity of $\gamma$ yields $t_1 \in (0, \tfrac{1}{2})$ and $t_2 \in (\tfrac{1}{2}, 1)$ such that $\gamma([0, t_1]) \subseteq O$ and $\gamma([t_2, 1]) \subseteq O$. Because $\gamma$ is injective, neither $\gamma(t_1)$ nor $\gamma(t_2)$ belongs to $\{\iota(0), \omega\} = p^{-1}(\{\iota(0)\})$, so $p(\gamma(t_1)) \ne \iota(0)$ and $p(\gamma(t_2)) \ne \iota(0)$. Since $W(\{0\}) = \{\iota(0)\}$, the roots $p_1 = r(p(\gamma(t_1)))$ and $p_2 = r(p(\gamma(t_2)))$ in $[0, \tfrac{1}{2})$ are both strictly positive.

Set $s = \tfrac{1}{2} \min(p_1, p_2) \in (0, \tfrac{1}{2})$. For any $s \in (0, \tfrac{1}{2})$, partitioning $U_0 \setminus \{s\}$ into the disjoint open sets $L = [0, s)$ and $R = (s, \tfrac{1}{2})$ splits $W \setminus \{\iota(s)\}$ into the disjoint open subsets $W(L)$ and $W(R) \cup V_s$, where $V_s = W(\{s\}) \setminus \{\iota(s)\}$ is open in $H$ (for every $i \in J$, $c_i^{-1}(V_s)$ is $T \setminus \{a^-, a^+\}$ if $x_i = \iota(s)$, $T \setminus \{a^-\}$ if $x_i \in V_s$, and $\emptyset$ otherwise).

Now $p \circ \gamma([0, t_1])$ is a connected subset of $W$ containing $p(\gamma(0)) = \iota(0) \in W(L)$ and $p(\gamma(t_1)) \in W(R)$ (since $p_1 > s$), so there exists $u \in (0, t_1)$ with $p(\gamma(u)) = \iota(s)$. Symmetrically, $p \circ \gamma([t_2, 1])$ is a connected subset of $W$ containing $p(\gamma(t_2)) \in W(R)$ and $p(\gamma(1)) = \iota(0) \in W(L)$, so there exists $v \in (t_2, 1)$ with $p(\gamma(v)) = \iota(s)$. Because $s > 0$, we have $\iota(s) \ne \iota(0)$ and therefore $p^{-1}(\{\iota(s)\}) = \{\iota(s)\}$ is a singleton. Thus $\gamma(u) = \iota(s) = \gamma(v)$ with $u < t_1 < \tfrac{1}{2} < t_2 < v$, contradicting injectivity of $\gamma$. Hence $X$ is not injectively path connected. $\blacksquare$
