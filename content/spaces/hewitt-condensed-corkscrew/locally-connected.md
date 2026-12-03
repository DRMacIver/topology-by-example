---
value: false
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.not_locallyConnectedSpace
---
In the Tychonoff corkscrew $T$, fix the isolated ordinary point $p = (0, 0)$ in quadrant $P_0$ and disjoint open neighbourhoods $A_-$ of $a^-$ and $A_+$ of $a^+$ excluding $p$, as in the [construction of disjoint open sets](countable-chain-condition.md). Let $x = q_0(p)$ be the copy of $p$ in $T_0$, and let $U \subseteq X$ be the open neighbourhood of $x$ obtained by [expanding](results/neighbourhoods.md) the single nonempty seed $\{p\}$ in $T_0$ using $A_-$ and $A_+$ in every copy.

Suppose for contradiction that $V$ is a connected open neighbourhood of $x$ with $V \subseteq U$. In the copy $T_i$ with index $i = \Gamma(x, x)$, we have $q_i(a^+) = x \in V$. Since $q_i^{-1}(V)$ is an open neighbourhood of $a^+$ in $T_i$, there is an integer $N$ such that $q_i^{-1}(V)$ contains every quadrant $P_m$ of $T_i$ with $m \ge N$. Set $n = \max(N, 1)$, let $p_n = (0, 0) \in P_n$ be the corresponding isolated ordinary point in quadrant $P_n$ of $T_i$, and put $y = q_i(p_n)$. Then $y \in V$, and $y \ne x$ because $y$ lies in quadrant $n \ge 1$ while $x$ lies in quadrant $0$.

Form a second open set $W \subseteq X$ by [expanding](results/neighbourhoods.md) the single nonempty seed $\{p_n\}$ in $T_i$ using the same two end neighbourhoods $A_-$ and $A_+$ in every copy. Then $y \in V \cap W$, whereas $x \notin W$: $x \ne y$ is not the seed of $W$, and in its own copy $T_0$ its representative $p$ belongs to neither $A_-$ nor $A_+$, so $x$ cannot be reached by any attachment step.

We claim that $U \setminus W$ is open in $X$. Fix any copy $T_j$ and consider $q_j^{-1}(U \setminus W) = q_j^{-1}(U) \setminus q_j^{-1}(W)$. By the [expansion formula](results/neighbourhoods.md), $q_j^{-1}(U)$ is the union of its seed in $T_j$ (either $\{p\}$ when $j = 0$, or $\emptyset$) together with whichever of the disjoint open sets $A_-, A_+$ have their attached point in $U$. Likewise, $q_j^{-1}(W)$ is the union of its closed singleton seed in $T_j$ (either $\{p_n\}$ when $j = i$, or $\emptyset$) together with whichever of $A_-, A_+$ have their attached point in $W$. For any $t \in q_j^{-1}(U) \setminus q_j^{-1}(W)$:

- if $t$ is the seed of $U$ in $T_j$, then $\{t\} = \{p\}$ is already an open neighbourhood of $t$ in $T_j$ contained in $q_j^{-1}(U) \setminus q_j^{-1}(W)$;
- if $t \in A_e$ for some end $e \in \{a^-, a^+\}$ with $q_j(e) \in U$, then $q_j(e) \notin W$ (otherwise $A_e \subseteq q_j^{-1}(W)$), and $t$ is not the seed of $W$ in $T_j$. Since $A_-$ and $A_+$ are disjoint and the seed of $W$ in $T_j$ is closed, $A_e$ minus the seed of $W$ in $T_j$ is an open neighbourhood of $t$ in $T_j$ contained in $q_j^{-1}(U) \setminus q_j^{-1}(W)$.

Hence $q_j^{-1}(U \setminus W)$ is open in $T_j$ for every $j < \omega_1$, so $U \setminus W$ is open in $X$. Because $V \subseteq U = (U \setminus W) \cup W$ with $x \in V \cap (U \setminus W)$ and $y \in V \cap W$, the disjoint open sets $U \setminus W$ and $W$ separate $V$, contradicting the connectedness of $V$. $\blacksquare$
