---
value: false
status: lean
lean: TopologyByExample.ScatteredDoubleInterval.not_countablyMetacompactSpace
---
For each $n \in \mathbb{N}$, define
$$D_n = \{t \in I : t = q + m\sqrt{2} \text{ for some } m \ge n \text{ and } q \in \mathbb{Q}\}, \qquad F_n = D_n \times \{1\} \subseteq X.$$
Each $F_n$ is a subset of the upper layer and is therefore closed in $X$, and $F_0 \supseteq F_1 \supseteq \cdots$.

*Claim 1: $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$.* Suppose $(t, 1) \in \bigcap_{n \in \mathbb{N}} F_n$. From $(t, 1) \in F_0$ there exist $m_0 \in \mathbb{N}$ and $q_0 \in \mathbb{Q}$ with $t = q_0 + m_0\sqrt{2}$. From $(t, 1) \in F_{m_0 + 1}$ there exist $m_1 \ge m_0 + 1$ and $q_1 \in \mathbb{Q}$ with $t = q_1 + m_1\sqrt{2}$. Then $\sqrt{2} = (q_0 - q_1)/(m_1 - m_0) \in \mathbb{Q}$, contradicting the irrationality of $\sqrt{2}$.

*Claim 2: Every open superset of $F_n$ has dense Euclidean interior on the lower layer.* Fix $n \in \mathbb{N}$ and let $U \subseteq X$ be open with $F_n \subseteq U$. Write $G_U$ for the Euclidean interior in $I$ of $\{t \in I : (t, 0) \in U\}$. For every $t \in I$ of the form $q + n\sqrt{2}$ with $q \in \mathbb{Q}$, we have $(t, 1) \in F_n \subseteq U$, so openness of $U$ gives a Euclidean open neighbourhood $V \subseteq I$ of $t$ with $V \times \{0\} \subseteq U$, whence $t \in G_U$. Every nonempty Euclidean open subset of $I$ contains a nonempty open interval $(a, b) \subseteq I$, and choosing a rational $q \in (a - n\sqrt{2}, b - n\sqrt{2})$ yields $q + n\sqrt{2} \in (a, b) \cap G_U$. Therefore $G_U$ is dense in $I$.

Suppose for contradiction that $X$ is countably metacompact. Since [decreasing closed sets with empty intersection admit open supersets with empty intersection in a countably metacompact space](../../theorems/countably-metacompact-decreasing-closed-sets.md), there exist open sets $U_n \supseteq F_n$ ($n \in \mathbb{N}$) with $\bigcap_{n \in \mathbb{N}} U_n = \emptyset$. By Claim 2, the sets $G_{U_n}$ ($n \in \mathbb{N}$) are dense Euclidean open subsets of the compact Hausdorff (hence Baire) space $I$. By the Baire category theorem, there exists $t \in \bigcap_{n \in \mathbb{N}} G_{U_n}$. Then $(t, 0) \in \bigcap_{n \in \mathbb{N}} U_n$, contradicting $\bigcap_{n \in \mathbb{N}} U_n = \emptyset$. Hence $X$ is not countably metacompact. $\blacksquare$
