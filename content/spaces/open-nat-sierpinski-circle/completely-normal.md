---
value: true
status: lean
lean: TopologyByExample.OpenNatSierpinskiCircle.completelyNormalSpace
---
## Proof

Let $A, C \subseteq Y$ be separated subsets, meaning $\overline{A} \cap C = \emptyset$ and $A \cap \overline{C} = \emptyset$. If $A = \emptyset$, the open sets $\emptyset$ and $Y$ separate $A$ and $C$; if $C = \emptyset$, the open sets $Y$ and $\emptyset$ separate them. Assume now that $A$ and $C$ are both nonempty.

We show that $A \cup C \subseteq \iota_1(B)$. Suppose for a contradiction that $\iota_2(m) \in A$ for some $m \in \mathbb{N}$, and pick any $c \in C$. If $c = \iota_1(x)$, then every open neighbourhood of $\iota_2(m)$ contains $\iota_1(B)$, so $\iota_2(m) \in \overline{\{c\}} \subseteq \overline{C}$, contradicting $A \cap \overline{C} = \emptyset$. If $c = \iota_2(n)$, then either $n \le m$ (giving $\iota_2(m) \in \overline{\{c\}} \subseteq \overline{C}$) or $m \le n$ (giving $c \in \overline{\{\iota_2(m)\}} \subseteq \overline{A}$), contradicting that $A$ and $C$ are separated. Thus $A \subseteq \iota_1(B)$, and exchanging the roles of $A$ and $C$ gives $C \subseteq \iota_1(B)$.

Because $\iota_1 : B \to Y$ is an open embedding, $\iota_1^{-1}(A)$ and $\iota_1^{-1}(C)$ are separated in the Sierpiński circle $B$. Since $B$ is [completely normal](../sierpinski-circle/completely-normal.md), there exist disjoint open sets $U, V \subseteq B$ with $\iota_1^{-1}(A) \subseteq U$ and $\iota_1^{-1}(C) \subseteq V$. Then $\iota_1(U)$ and $\iota_1(V)$ are disjoint open sets in $Y$ containing $A$ and $C$ respectively. $\blacksquare$
