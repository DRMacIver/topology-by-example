---
value: true
status: lean
lean: TopologyByExample.UltrafilterCorkscrewTreeRudin.biconnectedSpace
---
We first show that for every $B \in \mathcal{U}$, the complement $Y_B = X \setminus \{a_n : n \in B\}$ is totally disconnected. For any $B \in \mathcal{U}$, removing $\{r_n : n \in B\}$ from $H_{\mathcal{U}}$ splits $H_{\mathcal{U}} \setminus \{r_n : n \in B\}$ into two disjoint open sets $L_B$ (containing $a^-$, all levels $k \ge 1$, and the $\mathcal{U}$-side of level $0$ minus $K$) and $M_B$ (containing the complement of $B$ in level $0$).

Let $C \subseteq Y_B$ be connected. If $C$ contains a child node $u = (w_0, p_0)$ and another point $v \ne u$ with $d(v) \le d(u)$, pick a clopen neighbourhood $O_0$ of $p_0$ in $H_{\mathcal{U}}$ avoiding $a^-$, $R_0$, and $c_{w_0}^{-1}(\{v\})$, and form the $L_B$-descendant hull $U$ of $\{(w_0, p) : p \in O_0\}$. Both $U$ and $Y_B \setminus U$ are open in $X$, separating $u$ from $v$, a contradiction. Similarly, if $C$ contains an apex $a_m$ ($m \notin B$) and another depth-$0$ point $v \ne a_m$, the $L_B$-descendant hull of $\{a_m\}$ together with the full level-$0$ column at $m$ in every copy gives an open separation of $Y_B$ separating $a_m$ from $v$. Hence if $C$ has more than one point then $C \subseteq \iota(S)$, which is impossible because $\iota$ is an embedding and Rudin’s Dowker space is a P-space and therefore totally separated, hence totally disconnected. Thus $Y_B$ is totally disconnected.

Now suppose $A, C \subseteq X$ are disjoint connected subsets, neither a subsingleton. If $E = \{n \in \mathbb{N} : a_n \in A\} \notin \mathcal{U}$, then $\mathbb{N} \setminus E \in \mathcal{U}$ and $A \subseteq Y_{\mathbb{N} \setminus E}$, forcing $A$ to be a subsingleton. Hence $E \in \mathcal{U}$, and similarly $\{n \in \mathbb{N} : a_n \in C\} \in \mathcal{U}$. Because $\mathcal{U}$ is a filter, these two sets meet, contradicting $A \cap C = \emptyset$. Thus $X$ is biconnected. $\blacksquare$
