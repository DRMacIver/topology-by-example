---
value: false
status: lean
lean: TopologyByExample.ClosureComplementSubsets.not_locallyConnected_complement
---
## Proof

The connected component of $0$ in $\mathbb{R} \setminus A$ contains no positive point: for any $x > 0$ there is $n \ge 1$ with $0 < 1/n < x$, and since $1/n \notin \mathbb{R} \setminus A$, any subset of $\mathbb{R} \setminus A$ containing both $0$ and $x$ is separated by $(-\infty, 1/n)$ and $(1/n, \infty)$. On the other hand, for each $n \ge 1$ the midpoint $\tfrac{1}{2}\bigl(1/n + 1/(n+1)\bigr)$ lies strictly between consecutive reciprocals, hence belongs to $\mathbb{R} \setminus A$, and these midpoints converge to $0$. Therefore no neighbourhood of $0$ in $\mathbb{R} \setminus A$ is contained in $(-\infty, 0]$, so the connected component of $0$ is not open. Because connected components of a locally connected space are open, $\mathbb{R} \setminus A$ is not locally connected. $\blacksquare$
