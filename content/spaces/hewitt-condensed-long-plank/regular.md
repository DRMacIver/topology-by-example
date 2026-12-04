---
value: true
status: lean
lean: TopologyByExample.HewittCondensedLongPlank.regularSpace
---
Let $x = (i_0, k_0, p_0) \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. We construct a closed neighbourhood of $x$ contained in $U$.

First, the corkscrew $T$ is regular: $P$ is an open subspace of the compact Hausdorff product $L^* \times I$, hence regular, so the two-ended disjoint sum of integer-indexed copies of $P$ is regular, and the quotient map onto $T$ is a closed map with finite fibres (at most three points per fibre), which preserves regularity.

Given families of subsets $S_i \subseteq T \setminus \{a^-, a^+\}$ and $A_{i,e} \subseteq T$ (for $i \in \mathbb{R}$ and $e \in \{a^-, a^+\}$) such that each $A_{i,e}$ contains $e$ and avoids the opposite end $e'$, define the *expansion* $E(S, A) \subseteq X$ inductively as the smallest set containing $c_i(S_i)$ for all $i$ and closed under the rule: whenever $c_i(e) \in E(S, A)$ and $t \in A_{i,e} \setminus \{a^-, a^+\}$, the ordinary point $c_i(t)$ belongs to $E(S, A)$. For every $i \in \mathbb{R}$,
$$c_i^{-1}(E(S, A)) = S_i \cup \bigcup_{\substack{e \in \{a^-, a^+\} \\ c_i(e) \in E(S, A)}} A_{i,e}.$$
Hence $E(S, A)$ is open whenever all $S_i$ and $A_{i,e}$ are open, and closed whenever all $S_i$ and $A_{i,e}$ are closed (as the union over $e$ is finite).

Because $c_{i_0}^{-1}(U) \setminus \{a^-, a^+\}$ is an open neighbourhood of $t_0 = (k_0, p_0)$ in the regular space $T$, choose an open neighbourhood $S_{i_0}$ of $t_0$ in $T$ with $\overline{S_{i_0}} \subseteq c_{i_0}^{-1}(U) \setminus \{a^-, a^+\}$, and set $S_i = \emptyset$ for $i \ne i_0$. For each $i \in \mathbb{R}$ and $e \in \{a^-, a^+\}$ with opposite end $e'$, regularity of $T$ gives an open neighbourhood $A_{i,e}$ of $e$ such that $\overline{A_{i,e}} \subseteq c_i^{-1}(U) \setminus \{e'\}$ when $c_i(e) \in U$, and $\overline{A_{i,e}} \subseteq T \setminus \{e'\}$ otherwise.

Set $G = E(S, A)$ and $F = E(\overline{S}, \overline{A})$. Then $G$ is open, $F$ is closed, and $x \in G \subseteq F$. By induction on the definition of $F$, every point of $F$ lies in $U$: the seed $c_{i_0}(\overline{S_{i_0}})$ lies in $U$, and whenever $c_i(e) \in F \cap U$ the choice of $A_{i,e}$ ensures $c_i(\overline{A_{i,e}}) \subseteq U$. Thus $F$ is a closed neighbourhood of $x$ contained in $U$. $\blacksquare$
