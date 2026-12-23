---
value: true
status: lean
lean: TopologyByExample.HewittBaseCondensation.regularSpace
---
Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. We construct a closed neighbourhood of $x$ contained in $U$.

Given a subset $S_0 \subseteq B$, a family $S_i \subseteq T \setminus \{a^-, a^+\}$ ($i \in \Lambda$), and sets $A_{i,e} \subseteq T$ ($i \in \Lambda$, $e \in \{a^-, a^+\}$) such that each $A_{i,e}$ contains $e$ and misses the opposite end $e'$, define the *expansion* $E(S_0, S, A) \subseteq X$ inductively as the smallest set containing $\iota(S_0)$ and $c_i(S_i)$ for all $i \in \Lambda$, and closed under the rule: whenever $c_i(e) \in E(S_0, S, A)$ and $t \in A_{i,e} \setminus \{a^-, a^+\}$, the point $c_i(t)$ belongs to $E(S_0, S, A)$. Then $\iota^{-1}(E(S_0, S, A)) = S_0$ and, for every $i \in \Lambda$,
$$
c_i^{-1}(E(S_0, S, A)) = S_i \cup \bigcup_{\substack{e \in \{a^-, a^+\} \\ c_i(e) \in E(S_0, S, A)}} A_{i,e}.
$$
Hence $E(S_0, S, A)$ is open whenever $S_0$, all $S_i$, and all $A_{i,e}$ are open, and closed whenever $S_0$, all $S_i$, and all $A_{i,e}$ are closed (as the union over $e$ is finite).

For each $i \in \Lambda$ and $e \in \{a^-, a^+\}$ with opposite end $e'$, regularity of the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/regular.md) gives an open neighbourhood $A_{i,e}$ of $e$ in $T$ such that $\overline{A_{i,e}} \subseteq c_i^{-1}(U) \setminus \{e'\}$ when $c_i(e) \in U$, and $\overline{A_{i,e}} \subseteq T \setminus \{e'\}$ otherwise.

*Case $x = \iota(b_0)$ with $b_0 \in B$.* Because $B$ is [Hausdorff](../balogh-arc-space/t2.md) and [completely normal](../balogh-arc-space/completely-normal.md), it is completely regular (by [normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md)) and hence regular (by [completely regular spaces are regular](../../theorems/completely-regular-implies-regular.md)). Choose an open neighbourhood $S_0$ of $b_0$ in $B$ with $\overline{S_0} \subseteq \iota^{-1}(U)$, and set $S_i = \emptyset$ for all $i \in \Lambda$.

*Case $x = (i_0, k_0, y_0)$.* Because $c_{i_0}^{-1}(U) \setminus \{a^-, a^+\}$ is an open neighbourhood of $t_0 = (k_0, y_0)$ in the [regular Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/regular.md), choose an open neighbourhood $S_{i_0}$ of $t_0$ in $T$ with $\overline{S_{i_0}} \subseteq c_{i_0}^{-1}(U) \setminus \{a^-, a^+\}$, set $S_i = \emptyset$ for $i \ne i_0$, and set $S_0 = \emptyset$.

In both cases, set $G = E(S_0, S, A)$ and $F = E(\overline{S_0}, \overline{S}, \overline{A})$. Then $G$ is open, $F$ is closed, and $x \in G \subseteq F$. By induction on the definition of $F$, every point of $F$ lies in $U$: the seeds $\iota(\overline{S_0})$ and $c_i(\overline{S_i})$ lie in $U$, and whenever $c_i(e) \in F \cap U$ the choice of $A_{i,e}$ ensures $c_i(\overline{A_{i,e}}) \subseteq U$. Thus $F$ is a closed neighbourhood of $x$ contained in $U$. $\blacksquare$
