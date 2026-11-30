---
name: An Engel series on the Baire space
status: lean
lean: TopologyByExample.MichaelLineTimesIrrationals.engel_spec
order: 1
---
## Statement

For $f \in \mathbb{N}^{\mathbb{N}}$ and $k \in \mathbb{N}$ let
$d_k(f) = (k + 1)(f(k) + 3)$, and let
$$e(f) = \sum_{k = 0}^{\infty} \frac{1}{d_0(f) \, d_1(f) \cdots d_k(f)}.$$
The map $e \colon \mathbb{N}^{\mathbb{N}} \to \mathbb{R}$ is continuous (for the
Euclidean topology on $\mathbb{R}$), every value $e(f)$ is irrational, and for
every $f \in \mathbb{N}^{\mathbb{N}}$ and $n \in \mathbb{N}$ the Euclidean
closure of $e(N(f, n))$ contains a rational number.

## Proof

Each $d_k(f)$ is at least $3$, so the $k$-th term of the series is positive and
at most $3^{-(k+1)}$, and the series converges.

*Continuity.* The $k$-th term depends only on $f(0), \dots, f(k)$, so it is
constant on each set $N(f, k + 1)$ and hence continuous. The terms are bounded
by the summable sequence $3^{-(k+1)}$, so the series converges uniformly, and
its sum $e$ is continuous.

*Tails.* For $m \in \mathbb{N}$ let
$$t_m(f) = \sum_{k = 0}^{\infty} \frac{1}{d_m(f) \, d_{m+1}(f) \cdots d_{m+k}(f)},$$
so that $t_0 = e$. As above, $0 < t_m(f) \le \sum_{k \ge 0} 3^{-(k+1)} = 1/2$.
Taking out the first term and the common factor $1/d_m(f)$ of the others gives
$$t_m(f) = \frac{1 + t_{m+1}(f)}{d_m(f)}.$$

*Partial sums.* Let $D_n(f) = d_0(f) \cdots d_{n-1}(f)$ (with $D_0(f) = 1$), and
define natural numbers $A_n(f)$ by $A_0(f) = 0$ and
$A_{n+1}(f) = d_n(f) A_n(f) + 1$. Then
$$D_n(f) \, e(f) = A_n(f) + t_n(f) \quad \text{for every } n.$$
For $n = 0$ this says $e = t_0$. If it holds for $n$, then
$D_{n+1} e = d_n (A_n + t_n) = d_n A_n + 1 + t_{n+1} = A_{n+1} + t_{n+1}$, by the
formula for the tails. Both $D_n(f)$ and $A_n(f)$ depend only on
$f(0), \dots, f(n-1)$.

*Irrationality.* Suppose that $e(f) = p/q$ with $p$ an integer and $q \ge 1$ a
natural number. The number $q$ divides $d_{q-1}(f) = q (f(q - 1) + 3)$, which
divides $D_q(f)$. So $D_q(f) e(f) = (D_q(f)/q) \, p$ is an integer, and so is
$t_q(f) = D_q(f) e(f) - A_q(f)$. But $0 < t_q(f) \le 1/2$, a contradiction.

*A rational point in the closure.* Fix $f$ and $n$, and let
$r = A_n(f)/D_n(f)$, a rational number. For $j \in \mathbb{N}$ let $g_j$ agree
with $f$ except that $g_j(n) = j$. Then $g_j \in N(f, n)$, so
$D_n(g_j) = D_n(f)$ and $A_n(g_j) = A_n(f)$, and
$$e(g_j) - r = \frac{t_n(g_j)}{D_n(f)}, \qquad
0 < t_n(g_j) = \frac{1 + t_{n+1}(g_j)}{d_n(g_j)} \le \frac{3/2}{j + 3},$$
since $d_n(g_j) = (n + 1)(j + 3) \ge j + 3$. So $e(g_j) \to r$ as
$j \to \infty$, and $r$ lies in the closure of $e(N(f, n))$. $\blacksquare$
