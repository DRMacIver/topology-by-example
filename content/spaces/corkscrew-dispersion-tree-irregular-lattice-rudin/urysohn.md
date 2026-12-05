---
value: true
status: lean
lean: TopologyByExample.S1ClusterCUrysohnNonRegNonCM.t25Space
---
Let $x, y \in X$ be distinct points. We construct open neighbourhoods $O_1$ of $x$ and $O_2$ of $y$ contained in disjoint closed subsets $F_1, F_2 \subseteq X$, so that $\overline{O_1} \cap \overline{O_2} \subseteq F_1 \cap F_2 = \emptyset$.

First, $I$ is [totally separated](../irregular-lattice/totally-separated.md), hence Urysohn (as [totally separated spaces are Urysohn](../../theorems/totally-separated-implies-urysohn.md)), and $D$ is [normal](../rudin-dowker-space/normal.md) and [Hausdorff](../rudin-dowker-space/t2.md), hence regular and Urysohn (as [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md)). Therefore their disjoint sum $B = I \sqcup D$ is Urysohn (as [a disjoint sum of Urysohn spaces is Urysohn](../../theorems/sum-urysohn.md)).

For any choice of a truth value $p \in \{\text{true}, \text{false}\}$, a subset $S_0 \subseteq B$, and subsets $S_w, T^-_w, T^+_w \subseteq T$ (for $w \in N$) satisfying $a^-, a^+ \notin S_w$, $a^- \in T^-_w \setminus \{a^+\}$, and $a^+ \in T^+_w \setminus \{a^-\}$, let $G(p, S_0, S, T^-, T^+) \subseteq X$ be the smallest subset of $X$ containing $a$ if $p$ is true, $\iota(S_0)$, all child nodes $(w, k, y)$ with $(k, y) \in S_w$, all $(w, k, y)$ with $w \in G$ and $(k, y) \in T^-_w$, and (if $p$ is true) all $(w, k, y)$ with $(k, y) \in T^+_w$. Then $\iota^{-1}(G) = S_0$ and
$$c_w^{-1}(G) = S_w \cup \bigcup_{w \in G} T^-_w \cup \bigcup_{p} T^+_w.$$
Hence $G$ is open in $X$ when all parameters $S_0, S_w, T^-_w, T^+_w$ are open, and closed in $X$ when all parameters are closed. Moreover $G$ is monotone in each parameter. Because the Tychonoff corkscrew $T$ is [regular](../tychonoff-corkscrew/regular.md) and Hausdorff, $a^-$ and $a^+$ have open neighbourhoods $A^-$ and $A^+$ with disjoint closures $\overline{A^-} \cap \overline{A^+} = \emptyset$ in $T$.

*Case 1: $x = \iota(b_1)$ and $y = \iota(b_2)$ for distinct $b_1, b_2 \in B$.* Because $B$ is Urysohn, $b_1$ and $b_2$ have open neighbourhoods $U, V \subseteq B$ with $\overline{U} \cap \overline{V} = \emptyset$. Set
$$O_1 = G(\text{false}, U, \emptyset, A^-, A^+), \qquad F_1 = G(\text{false}, \overline{U}, \emptyset, \overline{A^-}, \overline{A^+}),$$
$$O_2 = G(\text{false}, V, \emptyset, A^-, A^+), \qquad F_2 = G(\text{false}, \overline{V}, \emptyset, \overline{A^-}, \overline{A^+}).$$
Then $O_1, O_2$ are open neighbourhoods of $x$ and $y$, $F_1, F_2$ are closed supersets of $O_1, O_2$, and by induction on the generation of $G$ every point of $F_1$ is a node with $\rho(w) \in \overline{U}$ while every point of $F_2$ is a node with $\rho(w) \in \overline{V}$. Hence $F_1 \cap F_2 = \emptyset$.

*Case 2: $x = a$ and $y = \iota(b)$ (or symmetrically).* Set
$$O_1 = G(\text{true}, \emptyset, \emptyset, A^-, A^+), \qquad F_1 = G(\text{true}, \emptyset, \emptyset, \overline{A^-}, \overline{A^+}),$$
$$O_2 = G(\text{false}, B, \emptyset, A^-, A^+), \qquad F_2 = G(\text{false}, B, \emptyset, \overline{A^-}, \overline{A^+}).$$
By induction on the generation of $F_2$, no point of $F_2$ lies in $F_1$: stage-$0$ points are excluded from $F_1$, and at any child $(w, k, y) \in F_2$ with $(k, y) \in \overline{A^-}$ and $w \notin F_1$, membership in $F_1$ would require either $w \in F_1$ or $(k, y) \in \overline{A^+}$, contradicting $\overline{A^-} \cap \overline{A^+} = \emptyset$.

*Case 3: at least one point is a child node.* Exchanging the roles of $x$ and $y$ if needed, suppose $x = (w_0, k_0, y_0)$. Because every ordinary point of the [scattered](../tychonoff-corkscrew/scattered.md) Hausdorff space $T$ has a compact neighbourhood, $(k_0, y_0)$ has a clopen neighbourhood $W_1 \subseteq T$ avoiding $a^-$ and $a^+$.
- If $y = a$, set $S_1(w_0) = W_1$ (and $\emptyset$ elsewhere), $T^-_w = A^- \setminus S_1(w)$, and $T^+_w = A^+ \setminus S_1(w)$. Because $S_1(w)$ is clopen in $T$, its complement is closed, so $\overline{T^-_w}$ and $\overline{T^+_w}$ are both disjoint from $S_1(w)$ and from each other. Taking $O_1 = G(\text{false}, \emptyset, S_1, T^-, T^+)$, $O_2 = G(\text{true}, \emptyset, \emptyset, T^-, T^+)$, and their closed counterparts $F_1, F_2$ with $\overline{T^-_w}, \overline{T^+_w}$, induction on the generation of $F_1$ gives $F_1 \cap F_2 = \emptyset$.
- If $y = \iota(b)$, the same $S_1, T^-, T^+$ with $O_2 = G(\text{false}, B, \emptyset, T^-, T^+)$ and its closed counterpart $F_2$ give $F_1 \cap F_2 = \emptyset$.
- If $y = (w_1, k_1, y_1)$, choose clopen neighbourhoods $W_1$ of $(k_0, y_0)$ and $W_2$ of $(k_1, y_1)$ in $T$ avoiding $a^-$ and $a^+$ with $W_1 \cap W_2 = \emptyset$ whenever $w_1 = w_0$. Define $S_1(w) = W_1$ for $w = w_0$ ($\emptyset$ otherwise), $S_2(w) = W_2$ for $w = w_1$ ($\emptyset$ otherwise), $E(w) = S_1(w) \cup S_2(w)$, $T^-_w = A^- \setminus E(w)$, and $T^+_w = A^+ \setminus E(w)$. Then $E(w)$ is clopen and disjoint from $\overline{T^-_w}$. Taking $O_1 = G(\text{false}, \emptyset, S_1, T^-, T^+)$, $O_2 = G(\text{false}, \emptyset, S_2, T^-, T^+)$, and their closed counterparts $F_1, F_2$, induction on the generation of $F_1$ gives $F_1 \cap F_2 = \emptyset$.

Hence $X$ is Urysohn. $\blacksquare$
