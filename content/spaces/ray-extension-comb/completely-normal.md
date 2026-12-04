---
value: true
status: lean
lean: TopologyByExample.RayExtensionComb.completelyNormalSpace
---
## Proof

Let $A, B \subseteq Y$ be separated subsets, meaning $\overline{A} \cap B = \emptyset$ and $A \cap \overline{B} = \emptyset$. If $A = \emptyset$, the open sets $\emptyset$ and $Y$ separate $A$ and $B$; if $B = \emptyset$, the open sets $Y$ and $\emptyset$ separate them. Assume now that $A$ and $B$ are both nonempty.

We show that $A \cup B \subseteq \iota_1(X)$. Suppose for a contradiction that $\iota_2(r) \in A$ for some $r \in \mathbb{R}$, and pick any $b \in B$. If $b = \iota_1(x)$, then every open neighbourhood of $\iota_2(r)$ contains $\iota_1(X)$, so $\iota_2(r) \in \overline{\{b\}} \subseteq \overline{B}$, contradicting $A \cap \overline{B} = \emptyset$. If $b = \iota_2(s)$, then either $r \le s$ (so $\iota_2(r) \in \overline{\{b\}} \subseteq \overline{B}$, contradicting $A \cap \overline{B} = \emptyset$) or $s \le r$ (so $b \in \overline{\{\iota_2(r)\}} \subseteq \overline{A}$, contradicting $\overline{A} \cap B = \emptyset$). Thus $A \subseteq \iota_1(X)$, and exchanging the roles of $A$ and $B$ gives $B \subseteq \iota_1(X)$.

Write $A_0 = \iota_1^{-1}(A)$ and $B_0 = \iota_1^{-1}(B)$ in the comb space $X$. Because $\iota_1 : X \to Y$ is an open embedding, $\overline{A_0}^X \cap B_0 = \emptyset$ and $A_0 \cap \overline{B_0}^X = \emptyset$. Since $X$ is [metrizable](../comb-space/metrizable.md), it is perfectly normal (since [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)) and therefore completely normal (since [perfectly normal spaces are completely normal](../../theorems/perfectly-normal-implies-completely-normal.md)). Hence there exist disjoint open sets $U, V \subseteq X$ with $A_0 \subseteq U$ and $B_0 \subseteq V$. Then $\iota_1(U)$ and $\iota_1(V)$ are disjoint open sets in $Y$ containing $A$ and $B$ respectively. $\blacksquare$
