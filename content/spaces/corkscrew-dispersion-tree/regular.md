---
value: true
status: lean
lean: TopologyByExample.CorkscrewDispersionTreeUnit.regularSpace
---
Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. We construct an open set $G$ and a closed set $F$ in $X$ with $x \in G \subseteq F \subseteq U$.

Given a truth value $\alpha \in \{\text{true}, \text{false}\}$, a root subset $S_0 \subseteq \{r\}$, ordinary seeds $S_w \subseteq T \setminus \{a^-, a^+\}$, and end neighbourhoods $A_w^-, A_w^+ \subseteq T$ (for $w \in N$) satisfying $a^- \in A_w^-$, $a^+ \notin A_w^-$, $a^+ \in A_w^+$, and $a^- \notin A_w^+$, define the *expansion* $E(\alpha, S_0, S, A^-, A^+) \subseteq X$ inductively as the smallest subset of $X$ such that:
1. $a \in E$ whenever $\alpha$ holds;
2. $S_0 \subseteq E$;
3. for every $w \in N$ and $(k, y) \in \mathbb{Z} \times P$, the child $(w, k, y)$ belongs to $E$ whenever $(k, y) \in S_w$, or $w \in E$ and $(k, y) \in A_w^-$, or $\alpha$ holds and $(k, y) \in A_w^+$.

For every $w \in N$,
$$c_w^{-1}(E) = S_w \cup \bigcup_{w \in E} A_w^- \cup \bigcup_{\alpha} A_w^+.$$
Hence $E$ is open whenever all $S_w$, $A_w^-$, and $A_w^+$ are open in $T$, and $E$ is closed whenever all $S_w$, $A_w^-$, and $A_w^+$ are closed in $T$.

Because $T$ is [regular](../tychonoff-corkscrew/regular.md) and Hausdorff, for each $w \in N$ choose open neighbourhoods $A_w^-$ of $a^-$ and $A_w^+$ of $a^+$ in $T$ such that $\overline{A_w^-} \subseteq c_w^{-1}(U) \setminus \{a^+\}$ if $w \in U$ and $\overline{A_w^-} \subseteq T \setminus \{a^+\}$ otherwise, and $\overline{A_w^+} \subseteq c_w^{-1}(U) \setminus \{a^-\}$ if $a \in U$ and $\overline{A_w^+} \subseteq T \setminus \{a^-\}$ otherwise.

*Case 1: $x = a$.* Set $G = E(\text{true}, \emptyset, \emptyset, A^-, A^+)$ and $F = E(\text{true}, \emptyset, \emptyset, \overline{A^-}, \overline{A^+})$.

*Case 2: $x = r$.* Set $G = E(\text{false}, \{r\}, \emptyset, A^-, A^+)$ and $F = E(\text{false}, \{r\}, \emptyset, \overline{A^-}, \overline{A^+})$.

*Case 3: $x = (w_0, k_0, y_0)$.* By regularity of $T$, choose an open neighbourhood $V$ of $(k_0, y_0)$ in $T$ with $\overline{V} \subseteq c_{w_0}^{-1}(U) \setminus \{a^-, a^+\}$. Define $S_{w_0} = V$ and $S_w = \emptyset$ for $w \ne w_0$, and set $G = E(\text{false}, \emptyset, S, A^-, A^+)$ and $F = E(\text{false}, \emptyset, \overline{S}, \overline{A^-}, \overline{A^+})$.

In all three cases $G$ is open, $F$ is closed, and $x \in G \subseteq F$. By induction on the expansion, every point of $F$ lies in $U$. Thus $F$ is a closed neighbourhood of $x$ contained in $U$. $\blacksquare$
