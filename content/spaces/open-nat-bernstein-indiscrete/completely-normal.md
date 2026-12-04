---
value: true
status: lean
lean: TopologyByExample.OpenNatBernsteinIndiscrete.completelyNormalSpace
---
## Proof

Let $C, D \subseteq Y$ be separated subsets, meaning $\overline{C} \cap D = \emptyset$ and $C \cap \overline{D} = \emptyset$. If $C = \emptyset$, the open sets $\emptyset$ and $Y$ separate $C$ and $D$; if $D = \emptyset$, the open sets $Y$ and $\emptyset$ separate them. Assume now that $C$ and $D$ are both nonempty.

We show that $C \cup D \subseteq \iota_1(B)$. Suppose for a contradiction that $\iota_2(m) \in C$ for some $m \in \mathbb{N}$, and pick any $d \in D$. If $d = \iota_1(x)$, then every open neighbourhood of $\iota_2(m)$ contains $\iota_1(B)$, so $\iota_2(m) \in \overline{\{d\}} \subseteq \overline{D}$, contradicting $C \cap \overline{D} = \emptyset$. If $d = \iota_2(n)$, then either $n \le m$ (giving $\iota_2(m) \in \overline{\{d\}} \subseteq \overline{D}$) or $m \le n$ (giving $d \in \overline{\{\iota_2(m)\}} \subseteq \overline{C}$), contradicting that $C$ and $D$ are separated. Thus $C \subseteq \iota_1(B)$, and exchanging the roles of $C$ and $D$ gives $D \subseteq \iota_1(B)$.

Because Bernstein's connected set $A$ is [metrizable](../bernstein-connected-set/metrizable.md), it is perfectly normal (since [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)) and hence completely normal (since [perfectly normal spaces are completely normal](../../theorems/perfectly-normal-implies-completely-normal.md)). Hence $B = A \times P$ is completely normal (by [the product of a completely normal space with an indiscrete space is completely normal](../../theorems/product-indiscrete-completely-normal.md)). Because $\iota_1 : B \to Y$ is an open embedding, $\iota_1^{-1}(C)$ and $\iota_1^{-1}(D)$ are separated in $B$, so there exist disjoint open sets $U, V \subseteq B$ with $\iota_1^{-1}(C) \subseteq U$ and $\iota_1^{-1}(D) \subseteq V$. Then $\iota_1(U)$ and $\iota_1(V)$ are disjoint open sets in $Y$ containing $C$ and $D$ respectively. $\blacksquare$
