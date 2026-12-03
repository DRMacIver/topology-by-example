---
name: The ambient subspace topology
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.isOpen_iff_ambient_trace
order: 20
references:
  - {source: steen-seebach-2e, locator: 'Example 92, definition and item 4'}
---
## Statement

Let $A = \bigsqcup_{i < \omega_1} T_i$ be the disjoint union of all copies of the Tychonoff corkscrew, viewing $X$ as the subset of ordinary points in $A$. Call a subset $W \subseteq A$ *ambient-open* if:

- $W \cap T_i$ is open in $T_i$ for every $i < \omega_1$; and
- whenever an ordinary point $x \in X$ belongs to $W$, every end $e \in \{a^-, a^+\}$ of any copy $T_i$ with $q_i(e) = x$ also belongs to $W$.

A subset $U \subseteq X$ is open in the final topology for the maps $q_i$ if and only if $U = W \cap X$ for some ambient-open set $W \subseteq A$.

## Proof

*Final open sets are traces of ambient-open sets.* Suppose that $U \subseteq X$ is open in the final topology, and define $W \subseteq A$ by $W \cap T_i = q_i^{-1}(U)$ for each $i < \omega_1$. Each trace $W \cap T_i$ is open in $T_i$ by definition of the final topology. If an ordinary point $x \in X$ belongs to $W$, then $x \in U$, so any end $e$ of $T_i$ with $q_i(e) = x$ lies in $q_i^{-1}(U) = W \cap T_i \subseteq W$. Moreover, since $q_i$ is the inclusion on the ordinary points of $T_i$, we have $W \cap X = U$.

*Traces of ambient-open sets are open in the final topology.* Conversely, let $U = W \cap X$ for an ambient-open set $W \subseteq A$, and fix $i < \omega_1$. We show that $q_i^{-1}(U)$ is open in $T_i$. On the ordinary points of $T_i$, $q_i^{-1}(U)$ agrees with $W \cap T_i$. For each end $e \in \{a^-, a^+\}$ of $T_i$, if $e \in q_i^{-1}(U)$ then $q_i(e) \in U \subseteq W$, so $e \in W \cap T_i$ by the second ambient-open condition. Thus $q_i^{-1}(U) \subseteq W \cap T_i$, and the difference $(W \cap T_i) \setminus q_i^{-1}(U)$ is a subset of $\{a^-, a^+\}$. Since each end is a closed singleton in $T_i$ and $W \cap T_i$ is open in $T_i$, removing at most two ends leaves an open set $q_i^{-1}(U)$ in $T_i$. $\blacksquare$
