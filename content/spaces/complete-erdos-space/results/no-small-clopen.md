---
name: The obstruction to a clopen basis
status: lean
lean: TopologyByExample.CompleteErdos.no_small_clopen
references:
- source: erdos-1940
  locator: pp. 734–736
---
## Statement

There is no clopen set $U \subseteq E_c$ with $0 \in U \subseteq \{x \in E_c : \lVert x \rVert_2 < 1\}$.

## Proof

Suppose such a clopen set $U$ exists. Starting with $u^{(0)} = 0$, we recursively construct points $u^{(n)} \in U$ supported in $\{0, \dots, n - 1\}$ (so $u^{(n)}_i = 0$ for all $i \ge n$). At stage $n$, the point obtained from $u^{(n)}$ by setting coordinate $n$ to $1/(d + 1)$ belongs to $E_c$ and converges in norm to $u^{(n)}$ as $d \to \infty$. Because $U$ is open and $u^{(n)} \in U$, there is a least integer $d_n \in \mathbb{N}$ such that setting coordinate $n$ of $u^{(n)}$ to $1/(d_n + 1)$ gives a point $u^{(n+1)} \in U$.

We must have $d_n \ge 1$: setting coordinate $n$ to $1/(0 + 1) = 1$ produces a vector of norm at least $1$, which lies outside $U$. By minimality of $d_n$, the point $v^{(n)} \in E_c$ obtained from $u^{(n)}$ by setting coordinate $n$ to $1/d_n$ lies outside $U$.

The sequence $(u^{(n)})_{n \in \mathbb{N}}$ is nonnegative, increases coordinatewise, and satisfies $\lVert u^{(n)} \rVert_2 < 1$ for all $n$. By the [monotone convergence theorem for $\ell^2$](../../../theorems/l2-monotone-bounded-convergence.md), $(u^{(n)})$ converges in norm to a limit $u \in H$ with $u_n = u^{(n+1)}_n = 1/(d_n + 1)$ for every $n$. Since $E_c$ is closed in $H$, we have $u \in E_c$. Moreover, $v^{(n)}$ and $u^{(n+1)}$ differ only in coordinate $n$, so
$$\lVert v^{(n)} - u^{(n+1)} \rVert_2 = \frac{1}{d_n} - \frac{1}{d_n + 1} = \frac{1}{d_n(d_n + 1)} \le \frac{1}{d_n + 1} = u_n.$$
Because $u \in \ell^2(\mathbb{N}, \mathbb{R})$, its coordinates satisfy $u_n \to 0$, so $v^{(n)}$ also converges in norm to $u$. Closedness of $U$ gives $u \in U$, while $v^{(n)} \notin U$ and closedness of $E_c \setminus U$ give $u \notin U$, a contradiction. $\blacksquare$
