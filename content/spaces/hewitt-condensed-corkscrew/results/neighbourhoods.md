---
name: Expanding a set through attached ends
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.preimage_grow
order: 40
---
## Statement

For each $i < \omega_1$, choose a *seed* $S_i \subseteq T_i$ containing neither end $a^-$ nor $a^+$, and for each end $e \in \{a^-, a^+\}$ of $T_i$, choose a subset $A_{i,e} \subseteq T_i$ containing $e$ and missing the other end. Let $G \subseteq X$ be the smallest subset of $X$ that contains $q_i(S_i)$ for every $i < \omega_1$ and satisfies the closure rule: whenever $q_i(e) \in G$ for an index $i < \omega_1$ and an end $e \in \{a^-, a^+\}$ of $T_i$, every ordinary point of $A_{i,e}$ belongs to $G$ (equivalently, $G$ is the set of points reached from the seeds in finitely many steps). Then for every $i < \omega_1$,
$$
q_i^{-1}(G) = S_i \cup \bigcup_{e \in \{a^-, a^+\} :\, q_i(e) \in G} A_{i,e}.
$$

## Proof

Fix $i < \omega_1$ and let $R_i$ denote the right-hand side of the displayed equation.

*Ordinary points.* Since $q_i$ restricts to the inclusion of the ordinary points of $T_i$ into $X$, an ordinary point $t \in T_i$ belongs to $q_i^{-1}(G)$ if and only if $q_i(t) \in G$. By the inductive definition of $G$, an ordinary point of copy $i$ is reached in $G$ either directly from its seed $S_i$ or via a closure step triggered by one of the ends $e \in \{a^-, a^+\}$ of $T_i$ with $q_i(e) \in G$ and $t \in A_{i,e}$. Thus $t \in q_i^{-1}(G)$ if and only if $t \in R_i$.

*Ends.* An end $e \in \{a^-, a^+\}$ belongs to $q_i^{-1}(G)$ if and only if $q_i(e) \in G$. On the right-hand side, $e \notin S_i$ and $e \notin A_{i,e'}$ for the opposite end $e' \ne e$, whereas $e \in A_{i,e}$. Hence $e \in R_i$ if and only if $q_i(e) \in G$. $\blacksquare$

In particular, when every seed $S_i$ and every piece $A_{i,e}$ is open in $T_i$, the expanded set $G$ is open in $X$. Similarly, when every $S_i$ and every $A_{i,e}$ is closed in $T_i$, the set $G$ is closed in $X$, since the displayed union has at most three terms in each copy $T_i$.
