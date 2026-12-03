---
value: false
status: lean
lean: TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
---
Enumerate the rational numbers without repetition as $q_0, q_1, \dots$, and for each $n \in \mathbb{N}$ put $F_n = \{(q_k, 1) : k \ge n\} \subseteq B$. Because the upper line $B$ is closed and discrete, every $F_n$ is closed in $X$. The sequence $(F_n)_{n \in \mathbb{N}}$ is decreasing with empty intersection.

Suppose for a contradiction that $X$ is countably metacompact. By the [decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md), there exist open sets $G_n \supseteq F_n$ in $X$ with $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. For each $n$, set $U_n = \{x \in \mathbb{R} : (x, 0) \in G_n\}$. By definition of the topology on $X$, each $U_n$ is open in $\mathbb{R}$. Moreover, for every $k \ge n$, since $(q_k, 1) \in F_n \subseteq G_n$, the set $G_n$ contains a punctured neighbourhood of $q_k$ in the lower line $A$, so $q_k$ lies in the closure of $U_n$ in $\mathbb{R}$. Because $\{q_k : k \ge n\}$ omits only finitely many rationals, it is dense in $\mathbb{R}$, and therefore each $U_n$ is dense in $\mathbb{R}$.

By the Baire category theorem for $\mathbb{R}$, there is a real number $x \in \bigcap_{n \in \mathbb{N}} U_n$. Then $(x, 0) \in \bigcap_{n \in \mathbb{N}} G_n$, contradicting $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. $\blacksquare$
