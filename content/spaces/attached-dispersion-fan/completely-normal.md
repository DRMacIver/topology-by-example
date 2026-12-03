---
value: true
status: lean
lean: TopologyByExample.AttachedDispersionFan.completelyNormalSpace
---
Let $C, D \subseteq A$ be separated sets, so $\overline{C} \cap D = \emptyset$ and $C \cap \overline{D} = \emptyset$. Because $K_0 = \iota(K)$ is closed in $A$, the traces $C_K = \iota^{-1}(C)$ and $D_K = \iota^{-1}(D)$ are separated in $K$: indeed, $\iota(\overline{C_K}^K) = \overline{C \cap K_0}^{K_0} = \overline{C \cap K_0}^A \subseteq \overline{C}^A$, which misses $D$, so $\overline{C_K}^K \cap D_K = \emptyset$, and symmetrically $C_K \cap \overline{D_K}^K = \emptyset$. Since $K$ is [metrizable](../knaster-kuratowski-fan/metrizable.md) and therefore completely normal, there exist disjoint open sets $U, V \subseteq K$ with $C_K \subseteq U$ and $D_K \subseteq V$.

*Case 1: neither $C$ nor $D$ contains $p_1$.* Then $C \subseteq r^{-1}(U)$ and $D \subseteq r^{-1}(V)$, which are disjoint open sets in $A$.

*Case 2: one of $C$ and $D$ contains $p_1$.* Exchanging the roles of $C$ and $D$ if necessary, assume $p_1 \in C$. Since every neighbourhood of $p_0$ contains $p_1$, we have $p_0 \in \overline{\{p_1\}} \subseteq \overline{C}$, so $p_0 \notin D$ (and $p_1 \notin D$ because $C \cap D = \emptyset$); hence $p \notin D_K$. Because $K$ is metrizable, $\{p\}$ is closed in $K$, so $V' = V \setminus \{p\}$ is open in $K$ and still contains $D_K$. Set
$$U' = r^{-1}(U) \cup \{p_1\}, \qquad W' = r^{-1}(V').$$
Both $U'$ and $W'$ are open in $A$ (since $\{p_1\}$ is open in $A$), $C \subseteq U'$, and $D \subseteq W'$. Moreover $U' \cap W' = \emptyset$: $r^{-1}(U)$ and $r^{-1}(V')$ are disjoint because $U \cap V' \subseteq U \cap V = \emptyset$, and $p_1 \notin r^{-1}(V')$ because $r(p_1) = p \notin V'$. $\blacksquare$
