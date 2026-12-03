---
name: Nonempty clopen sets are unbounded
status: lean
lean: TopologyByExample.CompleteErdosSpace.exists_norm_gt_of_isClopen
---
## Statement

For every nonempty clopen subset $U \subseteq E_d$ and every $R \in \mathbb{R}$, there is $x \in U$ with $\lVert x \rVert_2 > R$.

## Proof

*Clopen neighbourhoods of zero.* Suppose $0 \in U$ and $\lVert x \rVert_2 \le R$ for every $x \in U$. Starting with $u_0 = 0$, we recursively construct $u_n \in U$ supported in $\{0, \dots, n - 1\}$ (so the $n$-th coordinate of $u_n$ is $0$). Write $e_n$ for the $n$-th standard unit vector in $H$. At stage $n$, the points $u_n + 2^{-m} e_n \in E_d$ converge in norm to $u_n$ as $m \to \infty$, so openness of $U$ guarantees a least exponent $m_n \in \mathbb{N}$—and hence a largest allowed positive dyadic coordinate $q_n = 2^{-m_n}$—such that
$$u_{n+1} = u_n + q_n e_n \in U.$$

For every $n$, the partial sum $u_n = \sum_{k=0}^{n-1} q_k e_k$ lies in $U$ and therefore satisfies $\sum_{k=0}^{n-1} q_k^2 = \lVert u_n \rVert_2^2 \le R^2$, so $\sum_{k=0}^\infty q_k^2 < \infty$. Hence $x = (q_k)_{k \in \mathbb{N}}$ lies in $E_d$, $u_n \to x$ in norm, and $q_n \to 0$. For all sufficiently large $n$ we have $q_n < 1$ (that is, $m_n \ge 1$), so $2 q_n = 2^{-(m_n - 1)} \in C$ is still an allowed coordinate. Maximality of $q_n$ then gives
$$v_n = u_n + 2 q_n e_n \notin U.$$
Since $\lVert v_n - u_{n+1} \rVert_2 = q_n \to 0$, we also have $v_n \to x$ in norm. Closedness of $U$ gives $x \in U$, while closedness of $E_d \setminus U$ gives $x \notin U$, a contradiction.

*Arbitrary nonempty clopen sets.* Choose $a \in U$. Its truncations $a^{[N]} = (a_0, \dots, a_{N-1}, 0, 0, \dots)$ converge in norm to $a$, so $a^{[N]} \in U$ for some $N \in \mathbb{N}$. Define $T : E_d \to E_d$ by replacing the first $N$ coordinates of $y \in E_d$ with those of $a$. Because $\lVert T(y) - T(z) \rVert_2 \le \lVert y - z \rVert_2$, $T$ is continuous, and $T(0) = a^{[N]} \in U$. Hence $V = T^{-1}(U)$ is a clopen neighbourhood of $0$ in $E_d$.

If $\lVert z \rVert_2 \le R$ for all $z \in U$, then $V$ would be bounded as well: for every $y \in V$,
$$y = T(y) - a^{[N]} + y^{[N]}, \qquad \lVert y \rVert_2 \le R + \lVert a^{[N]} \rVert_2 + N,$$
since every coordinate of $y$ lies in $[0, 1]$ and therefore $\lVert y^{[N]} \rVert_2 \le \sqrt{N} \le N$. This contradicts the first part. $\blacksquare$
