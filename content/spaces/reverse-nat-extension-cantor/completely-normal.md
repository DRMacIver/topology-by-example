---
value: true
status: lean
lean: TopologyByExample.ReverseNatExtensionCantor.completelyNormalSpace
---
## Proof

Let $A, B \subseteq Y$ be separated subsets, meaning $\overline{A} \cap B = \emptyset$ and $A \cap \overline{B} = \emptyset$. If $A = \emptyset$, the open sets $\emptyset$ and $Y$ separate $A$ and $B$; if $B = \emptyset$, the open sets $Y$ and $\emptyset$ separate them. Assume now that $A$ and $B$ are both nonempty.

We show that $A \cup B \subseteq \iota_1(X)$. Suppose for a contradiction that $\iota_2(m) \in A$ for some $m \in \mathbb{N}$, and pick any $b \in B$. If $b = \iota_1(x)$, then every open neighbourhood of $\iota_2(m)$ contains $\iota_1(X)$, so $\iota_2(m) \in \overline{\{b\}} \subseteq \overline{B}$, contradicting $A \cap \overline{B} = \emptyset$. If $b = \iota_2(n)$, then either $n \le m$ (giving $\iota_2(m) \in \overline{\{b\}} \subseteq \overline{B}$, contradicting $A \cap \overline{B} = \emptyset$) or $m \le n$ (giving $b \in \overline{\{\iota_2(m)\}} \subseteq \overline{A}$, contradicting $\overline{A} \cap B = \emptyset$). Thus $A \subseteq \iota_1(X)$, and exchanging the roles of $A$ and $B$ gives $B \subseteq \iota_1(X)$.

Because $X$ is [metrizable](../../theorems/countable-power-metrizable.md), it is perfectly normal (since [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)) and hence completely normal (since [perfectly normal spaces are completely normal](../../theorems/perfectly-normal-implies-completely-normal.md)). Because $\iota_1 : X \to Y$ is an open embedding, $\iota_1^{-1}(A)$ and $\iota_1^{-1}(B)$ are separated in $X$, so there exist disjoint open sets $U, V \subseteq X$ with $\iota_1^{-1}(A) \subseteq U$ and $\iota_1^{-1}(B) \subseteq V$. Then $\iota_1(U)$ and $\iota_1(V)$ are disjoint open sets in $Y$ containing $A$ and $B$ respectively. $\blacksquare$
