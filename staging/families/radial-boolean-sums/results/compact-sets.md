---
name: Compact sets are closed in the product topology
order: 3
status: lean
lean: TopologyByExample.RadialTopology.BooleanSum.ordinary_of_isCompact
---
## Statement

Every compact subset of $X$ is closed in the product topology on $X$.

## Proof

Let $K$ be compact, and let $x\in X$ belong to the closure of $K$ in the product topology. We show $x\in K$. Choose points $y_n\in K$ and finite sets $S_n\subseteq I$ by recursion. Let $S_0$ be the support of $x$, let $y_n\in K$ agree with $x$ on $S_n$, and let $S_{n+1}$ be the union of $S_n$ and the support of $y_n$.

For every $j\in I$ the $j$-th coordinate of $y_n$ is $x_j$ for all but finitely many $n$. For $j\in\bigcup_nS_n$ this holds by the choice of the $y_n$. For other $j$ the coordinates of $x$ and of all $y_n$ are $0$.

As $K$ is compact, the sequence $(y_n)$ has a cluster point $y\in K$. Let $D\subseteq I$ be countable with $y_n\in X_D$ for all $n$. For every $j$ the set $\{z\in X_D:z_j=x_j\}$ is closed in $X$, by (C) in the [definition](../index.md), and it contains $y_n$ for all but finitely many $n$. So it contains $y$. Hence $y=x$. $\blacksquare$
