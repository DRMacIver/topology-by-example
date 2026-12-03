---
value: false
status: lean
lean: TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
references:
  - {source: erdos-1940, locator: "pp. 734–735", note: "A dyadic version of the boundary construction."}
---
For each $n \in \mathbb{N}$, let $e_n \in E$ be the $n$-th standard basis vector (having $1$ in coordinate $n$ and $0$ elsewhere). Suppose for a contradiction that $U$ is a clopen neighbourhood of $0$ contained in the open unit ball $\{x \in E : \lVert x \rVert < 1\}$.

Starting with $u_0 = 0 \in U$, we construct recursively a sequence $(u_n)_{n \in \mathbb{N}}$ in $U$ such that $u_n$ is supported on the first $n$ coordinates. Given $u_n \in U$, openness of $U$ gives some integer $m \ge 0$ with $u_n + 2^{-m} e_n \in U$; let $m_n \ge 0$ be the least such integer, and put
$$u_{n+1} = u_n + 2^{-m_n} e_n \in U.$$
Because the $n$-th coordinate of $u_n$ is $0$, we have $\lVert u_n + e_n \rVert^2 = \lVert u_n \rVert^2 + 1 \ge 1$, so $u_n + e_n \notin U$ and hence $m_n \ge 1$. By minimality of $m_n$, the point
$$v_n = u_n + 2^{-(m_n - 1)} e_n = u_n + 2 \cdot 2^{-m_n} e_n$$
does not belong to $U$.

Since $u_{n+1} \in U$ lies in the open unit ball, the partial sums $\lVert u_{n+1} \rVert^2 = \sum_{k=0}^n 2^{-2 m_k}$ are bounded by $1$. Hence $x = (2^{-m_k})_{k \in \mathbb{N}}$ is square-summable and belongs to $E$, with $\lVert x - u_n \rVert^2 = \sum_{k=n}^\infty 2^{-2 m_k} \to 0$. In particular $2^{-m_n} \to 0$, so $\lVert v_n - x \rVert \le \lVert v_n - u_n \rVert + \lVert u_n - x \rVert = 2 \cdot 2^{-m_n} + \lVert u_n - x \rVert \to 0$ as well. Since $u_n \in U$ and $U$ is closed, $x \in U$; since $v_n \notin U$ and $U$ is open, $x \notin U$, a contradiction. Therefore $0$ has no clopen neighbourhood contained in the open unit ball. $\blacksquare$
