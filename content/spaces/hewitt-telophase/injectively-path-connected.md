---
value: false
status: lean
lean: TopologyByExample.HewittTelophase.not_injectivelyPathConnectedSpace
---
Suppose for contradiction that there is an injective continuous path $\gamma : [0, 1] \to X$ from $\iota(0_0)$ to $\iota(0_1)$.

For any open set $U \subseteq B$ with $z_0 \notin U$, define an increasing sequence of subsets $G_n(U) \subseteq X$ inductively by $G_0(U) = \iota(U)$ and
$$G_{n+1}(U) = G_n(U) \cup \bigcup \{c_i(T \setminus \{a^-\}) : i \in J,\ x_i \in G_n(U)\},$$
and let $W(U) = \bigcup_{n=0}^{\infty} G_n(U)$. Because $z_0 \notin U$, no stage ever contains $\iota(z_0)$, so for each $i \in J$ the preimage $c_i^{-1}(W(U))$ is either $T \setminus \{a^-\}$ (if $x_i \in W(U)$) or $\emptyset$ (if $x_i \notin W(U)$), both open in $T$. Moreover $\iota^{-1}(W(U)) = U$ is open in $B$, so $W(U)$ is open in $X$. Note also that if $U, V \subseteq B \setminus \{z_0\}$ are disjoint, then $W(U)$ and $W(V)$ are disjoint by induction on the stage $n$, and if $0_b \notin U$ then $\iota(0_b) \notin W(U)$. Because no corkscrew end is attached to $0_0$ or $0_1$, $W(\{0_b\}) = \{\iota(0_b)\}$.

For each $b \in \{0, 1\}$, set $U_b = \{0_b\} \cup (0, \tfrac{1}{2}) \subseteq B$, which is open in $B \setminus \{z_0\}$, and put $W_b = W(U_b)$. Then $W_b$ is an open neighbourhood of $\iota(0_b)$ in $X$. Every point $y \in W_b$ has a well-defined root $r(y) \in U_b$ obtained by following the unique parent chain $c_i(k, p) \mapsto x_i$ finitely many steps down to $\iota(U_b)$.

*Claim 1: There exists $t_1 \in (0, \tfrac{1}{2})$ such that $\gamma([0, t_1]) \subseteq W_0$ and $\pi(r(\gamma(t_1))) > 0$.* Since $\gamma$ is continuous and $\gamma(0) = \iota(0_0) \in W_0$, there is $\delta \in (0, \tfrac{1}{2})$ with $\gamma([0, \delta]) \subseteq W_0$. Set $t_1 = \delta / 2 \in (0, \tfrac{1}{2})$. Since $\gamma$ is injective, $\gamma(t_1) \ne \gamma(0) = \iota(0_0)$. Because $W(\{0_0\}) = \{\iota(0_0)\}$, we cannot have $r(\gamma(t_1)) = 0_0$; hence $r(\gamma(t_1)) \in (0, \tfrac{1}{2})$, so $x_1 = \pi(r(\gamma(t_1))) > 0$.

*Claim 2: For every $s \in (0, x_1)$, there is $u \in [0, t_1]$ with $\gamma(u) = \iota(s)$.* Suppose $\iota(s) \notin \gamma([0, t_1])$. Partition $U_0 \setminus \{s\}$ into the disjoint open sets $L = \{0_0\} \cup (0, s)$ and $R = (s, \tfrac{1}{2})$. Their grown sets $W(L)$ and $W(R)$ are disjoint open subsets of $X$, and every point of $W_0 \setminus W(\{s\})$ belongs to $W(L) \cup W(R)$. Meanwhile, $V_s = W(\{s\}) \setminus \{\iota(s)\}$ is open in $X$: $\iota^{-1}(V_s) = \emptyset$, and for every $i \in J$ the preimage $c_i^{-1}(V_s)$ is $T \setminus \{a^-, a^+\}$ if $x_i = \iota(s)$, $T \setminus \{a^-\}$ if $x_i \in V_s$, and $\emptyset$ otherwise—each open in the T₁ space $T$. Thus $W_0 \setminus \{\iota(s)\}$ splits into the disjoint open sets $W(L)$ and $W(R) \cup V_s$, with $\gamma(0) = \iota(0_0) \in W(L)$ and $\gamma(t_1) \in W(R)$. Because $\gamma([0, t_1])$ is connected and misses $\iota(s)$, this is impossible.

Applying the symmetric argument near $t = 1$ inside $W_1$ gives $t_2 \in (\tfrac{1}{2}, 1)$ with $x_2 = \pi(r(\gamma(t_2))) > 0$ such that for every $s \in (0, x_2)$ there is $v \in [t_2, 1]$ with $\gamma(v) = \iota(s)$. Choosing $s = \min(x_1, x_2) / 2$ gives $u \in [0, t_1]$ and $v \in [t_2, 1]$ with $\gamma(u) = \iota(s) = \gamma(v)$, contradicting injectivity since $u \le t_1 < \tfrac{1}{2} < t_2 \le v$. Hence $X$ is not injectively path connected. $\blacksquare$
