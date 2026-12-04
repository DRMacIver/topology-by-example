---
value: false
status: lean
lean: TopologyByExample.ScatteredDoubleInterval.not_normalSpace
---
Let $Q = I \cap \mathbb{Q}$. The subsets $F_1 = Q \times \{1\}$ and $F_2 = (I \setminus Q) \times \{1\}$ of the upper layer are disjoint closed subsets of $X$.

Suppose for contradiction that $U$ and $V$ are disjoint open subsets of $X$ with $F_1 \subseteq U$ and $F_2 \subseteq V$. Let $O_U$ and $O_V$ be the Euclidean interiors in $I$ of $\{t \in I : (t, 0) \in U\}$ and $\{t \in I : (t, 0) \in V\}$, respectively.
- For every $t \in Q$, we have $(t, 1) \in F_1 \subseteq U$, so openness of $U$ gives a Euclidean open neighbourhood $W \subseteq I$ of $t$ with $W \times \{0\} \subseteq U$, whence $t \in O_U$.
- For every $t \in I \setminus Q$, we have $(t, 1) \in F_2 \subseteq V$, so openness of $V$ gives $t \in O_V$.

Hence $O_U$ and $O_V$ are Euclidean open subsets of $I$ covering $I$. Both are nonempty, because $0 \in Q \subseteq O_U$ and $\sqrt{2}/2 \in I \setminus Q \subseteq O_V$. Since $I$ is connected, there exists $s \in O_U \cap O_V$. Then $(s, 0) \in U \cap V$, contradicting $U \cap V = \emptyset$. Therefore $X$ is not normal. $\blacksquare$
