---
name: Countably compact linearly orderable spaces are sequentially compact
kind: implication
hypotheses: [linearly-orderable, countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.seqCompactSpace_of_exists_linearOrder
cross_ids:
  pi-base: [T000066, T000488]
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[linearly orderable](../properties/linearly-orderable.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $X$ carry the order topology of a linear order $<$, and let $(x_n)$ be a sequence in $X$.

*A monotone subsequence.* Call an index $n$ a *peak* if $x_m < x_n$ for every $m > n$. If there
are infinitely many peaks $n_0 < n_1 < \cdots$, then $x_{n_0} > x_{n_1} > \cdots$ is a decreasing
subsequence. Otherwise, choose $n_0$ beyond the last peak; since $n_0$ is not a peak there is
$n_1 > n_0$ with $x_{n_1} \ge x_{n_0}$; since $n_1$ is not a peak there is $n_2 > n_1$ with
$x_{n_2} \ge x_{n_1}$; and so on, giving a non-decreasing subsequence. Replacing the order by its
reverse, which has the same order topology, we may assume that the subsequence
$(y_k) = (x_{n_k})$ is non-decreasing.

*It converges.* Since $X$ is countably compact, $(y_k)$ has a cluster point $y$: every
neighbourhood of $y$ contains $y_k$ for infinitely many $k$. Every $y_k$ satisfies $y_k \le y$:
if $y_k > y$, the neighbourhood $\{z : z < y_k\}$ of $y$ would contain some $y_j$ with $j \ge k$,
but $y_j \ge y_k$. So every open ray $\{z : z < b\}$ with $b > y$ contains every $y_k$. If $a < y$,
the neighbourhood $\{z : z > a\}$ of $y$ contains some $y_j$, and then $y_k \ge y_j > a$ for every
$k \ge j$. Hence every subbasic open set containing $y$, and so every neighbourhood of $y$, contains
all but finitely many $y_k$: the subsequence converges to $y$. $\blacksquare$
