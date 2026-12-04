---
value: false
status: lean
lean: TopologyByExample.ScatteredOmegaOneInterval.not_completelyNormalSpace
---
Let $1$ be the successor of $0$ in $\omega_1$, let $Q = I \cap \mathbb{Q}$, and define
$$A = Q \times \{1\}, \qquad B = (I \setminus Q) \times \{1\}.$$

*Claim 1: $A$ and $B$ are separated.* For any point $p = (t, 1) \in B$, the set $W = \{p\} \cup (I \times \{0\})$ is an open neighbourhood of $p$ in $X$ disjoint from $A$, so $p \notin \overline{A}$. Thus $\overline{A} \cap B = \emptyset$. In the same way, for any $p = (t, 1) \in A$, the set $\{p\} \cup (I \times \{0\})$ is an open neighbourhood of $p$ disjoint from $B$, so $A \cap \overline{B} = \emptyset$.

*Claim 2: $A$ and $B$ have no disjoint open neighbourhoods.* Suppose for contradiction that $U$ and $V$ are disjoint open subsets of $X$ with $A \subseteq U$ and $B \subseteq V$. Let $O_U$ and $O_V$ be the Euclidean interiors in $I$ of $\{t \in I : (t, 0) \in U\}$ and $\{t \in I : (t, 0) \in V\}$, respectively.
- For every $t \in Q$, we have $(t, 1) \in A \subseteq U$, so openness of $U$ gives a Euclidean open neighbourhood $W \subseteq I$ of $t$ with $W \times \{0\} \subseteq U$, whence $t \in O_U$.
- For every $t \in I \setminus Q$, we have $(t, 1) \in B \subseteq V$, so openness of $V$ gives $t \in O_V$.

Hence $O_U$ and $O_V$ are Euclidean open subsets of $I$ with $O_U \cup O_V = I$. Both are nonempty, since $0 \in Q \subseteq O_U$ and $\sqrt{2}/2 \in I \setminus Q \subseteq O_V$. Because $I$ is connected, there exists $s \in O_U \cap O_V$. Then $(s, 0) \in U \cap V$, contradicting $U \cap V = \emptyset$. Therefore $X$ is not completely normal. $\blacksquare$
