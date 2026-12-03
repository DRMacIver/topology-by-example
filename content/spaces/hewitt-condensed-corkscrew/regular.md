---
value: true
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.regularSpace
references:
  - {source: steen-seebach-2e, locator: 'Example 92, item 3'}
---
Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. We construct a closed neighbourhood of $x$ contained in $U$.

Since $X$ is the disjoint union of the ordinary parts of the copies $T_i$, the point $x$ belongs to the ordinary part of a unique copy $T_{i_0}$, with representative $t_0 \in T_{i_0}$. Because $q_{i_0}^{-1}(U) \setminus \{a^-, a^+\}$ is an open neighbourhood of $t_0$ in $T_{i_0}$ and the [Tychonoff corkscrew is regular](../tychonoff-corkscrew/regular.md), there is an open neighbourhood $S_{i_0}$ of $t_0$ in $T_{i_0}$ such that $\overline{S_{i_0}} \subseteq q_{i_0}^{-1}(U) \setminus \{a^-, a^+\}$. Set $S_i = \emptyset$ for all $i \ne i_0$.

Next, for each $i < \omega_1$ and each end $e \in \{a^-, a^+\}$ of $T_i$, let $e'$ denote the opposite end of $T_i$. Again by regularity of $T_i$:
- if $q_i(e) \in U$, choose an open neighbourhood $A_{i,e}$ of $e$ in $T_i$ with $\overline{A_{i,e}} \subseteq q_i^{-1}(U) \setminus \{e'\}$;
- if $q_i(e) \notin U$, choose an open neighbourhood $A_{i,e}$ of $e$ in $T_i$ with $\overline{A_{i,e}} \subseteq T_i \setminus \{e'\}$.

Let $G$ be the [expansion](results/neighbourhoods.md) formed from the open seeds $S_i$ and open pieces $A_{i,e}$, and let $F$ be the expansion formed from the closed seeds $\overline{S_i}$ and closed pieces $\overline{A_{i,e}}$. Since the closures avoid the forbidden ends, the expansion formula applies to both: $G$ is open in $X$, $F$ is closed in $X$, and $x \in G \subseteq F$. Finally, $F \subseteq U$ by induction on the steps constructing $F$: the seed $q_{i_0}(\overline{S_{i_0}})$ lies in $U$, and whenever $q_i(e) \in U$ the choice of $A_{i,e}$ ensures that $q_i(\overline{A_{i,e}}) \subseteq U$. Thus $F$ is a closed neighbourhood of $x$ contained in $U$. $\blacksquare$
