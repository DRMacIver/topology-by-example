---
name: The smallest neighbourhood of a point of $(n, n + 1)$ is $S_n$
status: lean
lean: TopologyByExample.InterlockingInterval.nhds_eq_principal_S
order: 2
---
## Statement

Let $n \ge 1$ and $x \in (n, n + 1)$. A set is a neighbourhood of $x$ if and only if
it contains $S_n$.

## Proof

We first show that $S_n$ is the only generating set containing $x$. By definition $x \in (n, n + 1) \subseteq S_n$. Let $m \ge 1$ with $x \in S_m$. Since $x > n \ge 1 \ge \tfrac1m$, $x$ is not in $(0, \tfrac1m)$, so $m < x < m + 1$. Together with $n < x < n + 1$ this gives $m < n + 1$ and $n < m + 1$, so $m = n$.

The finite intersections of generating sets, together with $X$, form a base. Those
that contain $x$ are $X$ and $S_n$ itself, so the open sets containing $x$ are exactly
the open sets containing $S_n$. Since $S_n$ is open, a set is a neighbourhood of $x$
exactly when it contains $S_n$. $\blacksquare$
