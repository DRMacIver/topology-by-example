---
value: false
status: lean
lean: TopologyByExample.HewittStarIndiscreteLoop.not_locallyInjectivelyPathConnectedSpace
---
For any open set $U \subseteq S^1$ with $-1 \notin U$, define an increasing sequence of subsets $G_n(U) \subseteq H$ inductively by $G_0(U) = \iota(U)$ and
$$G_{n+1}(U) = G_n(U) \cup \bigcup \{c_i(T \setminus \{a^-\}) : i \in J,\ x_i \in G_n(U)\},$$
and set $W(U) = \bigcup_{n=0}^{\infty} G_n(U)$. Because $-1 \notin U$, $\iota(-1)$ never enters $W(U)$, so $\iota^{-1}(W(U)) = U$ and for each $i \in J$ the preimage $c_i^{-1}(W(U))$ is either $T \setminus \{a^-\}$ (when $x_i \in W(U)$) or $\emptyset$ (when $x_i \notin W(U)$). Hence $W(U)$ is open in $H$. By induction on $n$, disjoint subsets $U, V \subseteq S^1 \setminus \{-1\}$ have disjoint grown sets $W(U)$ and $W(V)$. Furthermore, because no corkscrew end is attached to $\iota(1)$, we have $W(\{1\}) = \{\iota(1)\}$.

Let $S_+ = \{z \in S^1 : \operatorname{Re} z > 0\}$ be the open right semicircle, which avoids $-1$ and contains $1$. Then $W_0 = W(S_+)$ is an open neighbourhood of $\iota(1)$ in $H$, so $U_0 = p^{-1}(W_0)$ is an open neighbourhood of $\iota(1)$ in $X$. Every point $y \in W_0$ has a unique root $r(y) \in S_+$ obtained by tracing the parent chain $c_i(k, q) \mapsto x_i$ finitely many steps down to $\iota(S_+)$.

Suppose for contradiction that $X$ is locally injectively path connected. Then there is an injectively path connected open neighbourhood $V \subseteq U_0$ of $\iota(1)$ in $X$. Because $\iota(1)$ and $\omega$ have the same open neighbourhoods in $X$, we also have $\omega \in V$. Hence there exists an injective continuous path $\gamma : [0, 1] \to V \subseteq U_0$ with $\gamma(0) = \iota(1)$ and $\gamma(1) = \omega$.

Consider the point $q = p(\gamma(\tfrac{1}{2})) \in W_0$. Since $\gamma$ is injective, $\gamma(\tfrac{1}{2})$ is distinct from both $\gamma(0) = \iota(1)$ and $\gamma(1) = \omega$, so $q \ne \iota(1)$. Because $W(\{1\}) = \{\iota(1)\}$, its root $r(q) \in S_+$ cannot equal $1$; hence $\operatorname{Im} r(q) \ne 0$. Let $y_0 = \tfrac{1}{2} \operatorname{Im} r(q) \in (-1, 1) \setminus \{0\}$, and let $z_* = \sqrt{1 - y_0^2} + i y_0 \in S_+ \setminus \{1\}$ be the unique point of $S_+$ with imaginary part $y_0$.

*Claim: $\iota(z_*)$ separates $\iota(1)$ from $q$ in $W_0$.* Partition $S_+ \setminus \{z_*\}$ into the two disjoint open sets
$$A = \{z \in S_+ : \operatorname{Im} z < y_0\}, \qquad B = \{z \in S_+ : \operatorname{Im} z > y_0\}.$$
Their grown sets $W(A)$ and $W(B)$ are disjoint open subsets of $H$, and $V_* = W(\{z_*\}) \setminus \{\iota(z_*)\}$ is open in $H$ and disjoint from $W(A) \cup W(B)$ (for each $i \in J$, $c_i^{-1}(V_*)$ is $T \setminus \{a^-, a^+\}$ if $x_i = \iota(z_*)$, $T \setminus \{a^-\}$ if $x_i \in V_*$, and $\emptyset$ otherwise). Thus $W_0 \setminus \{\iota(z_*)\}$ decomposes into two disjoint open sets separating $\iota(1)$ from $q$ (placing $V_*$ on the side of $q$: if $y_0 > 0$, put $O_1 = W(A)$ and $O_2 = W(B) \cup V_*$; if $y_0 < 0$, put $O_1 = W(B)$ and $O_2 = W(A) \cup V_*$).

Now $p \circ \gamma([0, \tfrac{1}{2}])$ is a connected subset of $W_0$ containing both $p(\gamma(0)) = \iota(1) \in O_1$ and $p(\gamma(\tfrac{1}{2})) = q \in O_2$, so it must contain $\iota(z_*)$; thus there is $t_1 \in [0, \tfrac{1}{2}]$ with $p(\gamma(t_1)) = \iota(z_*)$. Similarly, $p \circ \gamma([\tfrac{1}{2}, 1])$ is a connected subset of $W_0$ containing $q \in O_2$ and $p(\gamma(1)) = \iota(1) \in O_1$, so there is $t_2 \in [\tfrac{1}{2}, 1]$ with $p(\gamma(t_2)) = \iota(z_*)$. Because $z_* \ne 1$, we have $q \ne \iota(z_*)$ (as $\operatorname{Im} r(q) = 2 y_0 \ne y_0 = \operatorname{Im} z_*$), so $t_1 < \tfrac{1}{2} < t_2$, and $p^{-1}(\{\iota(z_*)\}) = \{\iota(z_*)\}$ is a singleton. Therefore $\gamma(t_1) = \iota(z_*) = \gamma(t_2)$ with $t_1 < t_2$, contradicting the injectivity of $\gamma$. Hence $X$ is not locally injectively path connected. $\blacksquare$
