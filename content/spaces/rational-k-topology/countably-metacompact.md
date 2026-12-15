---
value: false
status: lean
lean: TopologyByExample.RationalKTopology.not_countablyMetacompactSpace
---
Enumerate the rationals without repetition as $q_0, q_1, \dots$ and put $F_n = \{q_k : k \ge n\}$. Each $F_n$ is closed, as a set of rationals; the sets decrease and have empty intersection. Suppose the space were countably metacompact. By the [decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md) there would be open sets $G_n = U_n \setminus B_n \supseteq F_n$ with empty intersection. Each $U_n$ is a Euclidean open set containing the dense set $F_n$, so it is dense and open, and each $\mathbb{R} \setminus \{q_n\}$ is also dense and open. By the Baire category theorem for $\mathbb{R}$, the intersection $\bigl(\bigcap_n U_n\bigr) \cap \bigl(\bigcap_n (\mathbb{R} \setminus \{q_n\})\bigr)$ is dense and hence nonempty; it therefore contains an irrational $x$. Since $x \notin B_n$ we get $x \in \bigcap_n G_n$, a contradiction. $\blacksquare$
