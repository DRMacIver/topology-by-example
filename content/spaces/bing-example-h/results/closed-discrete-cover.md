---
name: A countable closed discrete cover
status: lean
lean: TopologyByExample.BingExampleH.closed_discrete_cover
---
## Statement

The set $M$ of distinguished points together with the sets
$$L_n = \{x \in X \setminus M : x(\emptyset) \le n\}, \qquad n \in \mathbb{N},$$
forms a countable cover of $X$ by closed discrete subspaces.

## Proof

Every point of $X \setminus M$ belongs to $L_{x(\emptyset)}$, so $M$ and the sets $L_n$ cover $X$.

The complement $X \setminus M$ consists of isolated points, so $M$ is closed. For each $x_p \in M$, the spike $N(p, \emptyset, 0)$ meets $M$ only at $x_p$, so $M$ is discrete.

Each $L_n$ consists of isolated points and is therefore discrete. It is also closed: every point of $(X \setminus M) \setminus L_n$ is isolated, and at each $x_p \in M$ every point $y \in N(p, \emptyset, n) \setminus \{x_p\}$ satisfies $y(\emptyset) > n + 1 > n$, so the spike $N(p, \emptyset, n)$ is disjoint from $L_n$. $\blacksquare$
