---
value: true
status: lean
lean: TopologyByExample.SierpinskiCircle.completelyNormalSpace
---
## Proof

Let $A, B \subseteq X$ be separated subsets, meaning $\overline{A} \cap B = \emptyset$ and $A \cap \overline{B} = \emptyset$. Because $S^1$ is [metrizable](../circle/metrizable.md), it is perfectly normal (since [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)) and hence completely normal (since [perfectly normal spaces are completely normal](../../theorems/perfectly-normal-implies-completely-normal.md)).

*Neither $A$ nor $B$ contains $d$.* Then $A, B \subseteq \iota(S^1)$. Because $\iota : S^1 \to X$ is an open embedding, $\iota^{-1}(A)$ and $\iota^{-1}(B)$ are separated in $S^1$, so there exist disjoint open sets $U, V \subseteq S^1$ with $\iota^{-1}(A) \subseteq U$ and $\iota^{-1}(B) \subseteq V$. Then $\iota(U)$ and $\iota(V)$ are disjoint open sets in $X$ containing $A$ and $B$ respectively.

*The point $d$ belongs to $A$.* Then $d \notin B$ (since $d \in A \subseteq \overline{A}$ and $\overline{A} \cap B = \emptyset$), and $\iota(-1) \notin B$ (otherwise $d \in \overline{\{\iota(-1)\}} \subseteq \overline{B}$, contradicting $A \cap \overline{B} = \emptyset$). In particular $\pi(b) \ne -1$ and $b = \iota(\pi(b))$ for every $b \in B$.

We show that $\pi(A)$ and $\pi(B)$ are separated in $S^1$. For any $b \in B$, we have $b \notin \overline{A}$, so there is an open neighbourhood $W \subseteq X$ of $b$ disjoint from $A$. Since $\pi(b) \ne -1$, the set $\iota^{-1}(W) \setminus \{-1\}$ is an open neighbourhood of $\pi(b)$ in $S^1$; if $a \in A$ had $\pi(a) \in \iota^{-1}(W) \setminus \{-1\}$, then $\pi(a) \ne -1$ would force $a = \iota(\pi(a)) \in W \cap A$, a contradiction. Thus $\pi(b) \notin \overline{\pi(A)}^{S^1}$, so $\overline{\pi(A)}^{S^1} \cap \pi(B) = \emptyset$.

Conversely, take any $a \in A$; then $a \notin \overline{B}$, so there is an open neighbourhood $W \subseteq X$ of $a$ disjoint from $B$. If $\pi(a) = -1$, then either $a = d$ or $a = \iota(-1)$, and in both cases $-1 \in \iota^{-1}(W)$, so $\iota^{-1}(W)$ is an open neighbourhood of $-1$ in $S^1$ disjoint from $\pi(B)$ (any $b \in B$ with $\pi(b) \in \iota^{-1}(W)$ satisfies $b = \iota(\pi(b)) \in W \cap B$). If $\pi(a) \ne -1$, then $\iota^{-1}(W) \setminus \{-1\}$ is an open neighbourhood of $\pi(a)$ in $S^1$ disjoint from $\pi(B)$. Thus $\pi(A) \cap \overline{\pi(B)}^{S^1} = \emptyset$.

Because $S^1$ is completely normal, there exist disjoint open sets $U, V \subseteq S^1$ with $\pi(A) \subseteq U$ and $\pi(B) \subseteq V$. Since $\pi : X \to S^1$ is continuous, $\pi^{-1}(U)$ and $\pi^{-1}(V)$ are disjoint open sets in $X$ containing $A$ and $B$ respectively.

*The point $d$ belongs to $B$.* Exchanging the roles of $A$ and $B$ reduces this case to the previous one. $\blacksquare$
