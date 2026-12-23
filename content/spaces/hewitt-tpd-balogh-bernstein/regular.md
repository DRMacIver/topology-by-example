---
value: true
status: lean
lean: TopologyByExample.HewittTPDCondensation.regularSpace
---
Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. We construct a closed neighbourhood of $x$ contained in $U$ using inductive expansion from seeds.

Given a base seed $S_0 \subseteq B$, corkscrew seeds $S_i \subseteq T \setminus \{a^-, a^+\}$, and end neighbourhoods $A_{i,e} \subseteq T$ (for $i \in I$ and $e \in \{a^-, a^+\}$) such that each $A_{i,e}$ contains $e$ and avoids the opposite end $e'$, define the *expansion* $E(S_0, S, A) \subseteq X$ inductively as the smallest set containing $\iota(S_0)$ and $c_i(S_i)$ for all $i \in I$ and closed under the rule: whenever $c_i(e) \in E(S_0, S, A)$ and $t \in A_{i,e} \setminus \{a^-, a^+\}$, the ordinary point $c_i(t)$ belongs to $E(S_0, S, A)$. Then $\iota^{-1}(E(S_0, S, A)) = S_0$ and, for every $i \in I$,
$$c_i^{-1}(E(S_0, S, A)) = S_i \cup \bigcup_{\substack{e \in \{a^-, a^+\} \\ c_i(e) \in E(S_0, S, A)}} A_{i,e}.$$
Hence $E(S_0, S, A)$ is open whenever $S_0$, all $S_i$, and all $A_{i,e}$ are open, and closed whenever all of them are closed.

The corkscrew $T$ is regular and Hausdorff, as shown in the proof that [Hewitt's condensed Bernstein TPD corkscrew is regular](../hewitt-bernstein-tpd/regular.md). So for each $i \in I$ and $e \in \{a^-, a^+\}$ with opposite end $e'$ there is an open neighbourhood $A_{i,e}$ of $e$ in $T$ such that $\overline{A_{i,e}} \subseteq c_i^{-1}(U) \setminus \{e'\}$ when $c_i(e) \in U$, and $\overline{A_{i,e}} \subseteq T \setminus \{e'\}$ otherwise.

*Case 1: $x = \iota(b_0)$ for some $b_0 \in B$.* Since $B$ is [completely normal](../balogh-bernstein-space/completely-normal.md) and [Hausdorff](../balogh-bernstein-space/t2.md), it is regular, so choose an open neighbourhood $V_0$ of $b_0$ in $B$ with $\overline{V_0} \subseteq \iota^{-1}(U)$. Set $G = E(V_0, \emptyset, A)$ and $F = E(\overline{V_0}, \emptyset, \overline{A})$.

*Case 2: $x = (i_0, k_0, y_0)$ is an ordinary point of copy $i_0$.* Regularity of $T$ yields an open neighbourhood $V$ of $(k_0, y_0)$ in $T$ with $\overline{V} \subseteq c_{i_0}^{-1}(U) \setminus \{a^-, a^+\}$. Define $S_{i_0} = V$ and $S_i = \emptyset$ for $i \ne i_0$, and set $G = E(\emptyset, S, A)$ and $F = E(\emptyset, \overline{S}, \overline{A})$.

In both cases $G$ is open, $F$ is closed, and $x \in G \subseteq F$. By induction on the expansion, every point of $F$ lies in $U$. Thus $F$ is a closed neighbourhood of $x$ contained in $U$. $\blacksquare$
