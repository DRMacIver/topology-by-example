---
value: false
status: lean
lean: TopologyByExample.ThetaSpace.not_sequentialSpace
---
## Proof

Let $M = \{m_i : i \in \mathbb{N}\}$, where $m_i = (i, 1/2)$. We show that $M$ is sequentially closed but not closed.

*$M$ is not closed.* Every open set containing $p_0$ contains $m_i$ for all $i$ in some member of $\mathcal{U}$, and members of $\mathcal{U}$ are nonempty. So $p_0 \in \overline{M} \setminus M$.

*$M$ is sequentially closed.* Let $(m_{i_n})$ converge to $q$. If $q$ lies on the arc at $i$, then this arc is an open set meeting $M$ only in $m_i$. So the sequence is eventually equal to $m_i$, and $q = m_i$ because the arc is Hausdorff.

Suppose instead that $q = p_0$. For $A \in \mathcal{U}$ the set
$$\{p_0\} \cup \{(i, t) : i \in \mathbb{N},\ 0 < t < 1/2\} \cup \{(i, t) : i \in A,\ 0 < t < 3/4\}$$
is open and contains $m_i$ only for $i \in A$. Hence $i_n \in A$ for all large $n$. Applied to cofinite sets $A$, this shows that $(i_n)$ takes each value only finitely often, so it has a subsequence $(i_{n_k})$ with distinct terms. Let $P = \{i_{n_{2k}} : k \in \mathbb{N}\}$. Then $i_n \in P$ for infinitely many $n$ and $i_n \notin P$ for infinitely many $n$. One of $P$ and $\mathbb{N} \setminus P$ belongs to $\mathcal{U}$, a contradiction. The homeomorphism exchanging $p_0$ with $p_1$ and $(i, t)$ with $(i, 1 - t)$ maps $M$ to itself, so $q = p_1$ is impossible too. $\blacksquare$
