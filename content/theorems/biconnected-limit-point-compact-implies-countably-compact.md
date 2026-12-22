---
name: Biconnected limit point compact spaces are countably compact
kind: implication
hypotheses: [biconnected, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompactSpace_of_biconnectedSpace_of_limitPointCompact
---
## Statement

Every [biconnected](../properties/biconnected.md), [limit point compact](../properties/limit-point-compact.md) space is [countably compact](../properties/countably-compact.md).

## Proof

Suppose for contradiction that a biconnected, limit point compact space $X$ is not countably compact, and let $(V_n)_{n \in \mathbb{N}}$ be a countable open cover of $X$ with no finite subcover. Setting $U_n = \bigcup_{i \le n} V_i$ yields an increasing open cover $(U_n)_{n \in \mathbb{N}}$ with $U_n \ne X$ for every $n$. Recursively choose a strictly increasing sequence of indices $(m_i)_{i \in \mathbb{N}}$ and points $a_i \in X$ such that $a_i \notin U_{m_i}$ and $a_i \in U_{m_{i+1}}$ for all $i$. Then the points $a_i$ are pairwise distinct, and $a_j \notin U_{m_i}$ whenever $i \le j$.

Because $X$ is limit point compact, the infinite set $S_0 = \{a_i : i \in \mathbb{N}\}$ has an accumulation point $z_0$. Choose $r$ with $z_0 \in U_{m_r}$. The intersection $S_0 \cap U_{m_r}$ is contained in $\{a_i : i < r\}$ and is therefore finite. If $z_0$ lay outside $\overline{\{x\}}$ for every $x \in (S_0 \cap U_{m_r}) \setminus \{z_0\}$, then intersecting $U_{m_r}$ with open neighbourhoods of $z_0$ avoiding each such point would yield a neighbourhood of $z_0$ meeting $S_0$ at most in $\{z_0\}$, contradicting that $z_0$ is an accumulation point of $S_0$. Hence there exists $x_0 \in S_0 \cap U_{m_r}$ with $x_0 \ne z_0$ and $z_0 \in \overline{\{x_0\}}$.

Next, the infinite set $S_1 = \{a_j : j \ge r\}$ has an accumulation point $z_1$. Since $U_{m_r}$ is open and disjoint from $S_1$, we have $z_1 \notin U_{m_r}$. Choosing $r'$ with $z_1 \in U_{m_{r'}}$, the intersection $S_1 \cap U_{m_{r'}}$ is finite, so the same argument produces $x_1 \in S_1$ with $x_1 \ne z_1$ and $z_1 \in \overline{\{x_1\}}$.

Since $z_0 \in \overline{\{x_0\}}$, the two-point set $\{x_0, z_0\}$ is connected and nondegenerate, and it lies inside $U_{m_r}$. Similarly, $\{x_1, z_1\}$ is connected and nondegenerate, and lies inside $X \setminus U_{m_r}$. These two disjoint nondegenerate connected sets contradict biconnectedness of $X$. $\blacksquare$
