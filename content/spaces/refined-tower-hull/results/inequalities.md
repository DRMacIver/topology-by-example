---
name: Inequalities satisfied by the points of the hull
status: lean
lean: TopologyByExample.TowerHull.towerHull_subset
order: 10
---
## Statement

Every point $f\in K$ has the following properties.

1. $0\le f_x\le1$ for all $x\in X$.
2. $\sum_{n\in G}f_n\le1$ for every finite $G\subseteq\mathbb N$.
3. Let $\alpha\le\beta<\tau$, and let $F,G\subseteq\mathbb N$ be finite sets with $C_\alpha\setminus C_\beta\subseteq F$ and $G\subseteq C_\beta\setminus C_\alpha$. Then $f_\alpha+\sum_{n\in G}f_n\le f_\beta+\sum_{n\in F}f_n$.

## Proof

Each of the conditions is a linear inequality in finitely many coordinates. So the set of all $f\in\mathbb R^X$ that satisfy them is closed and convex. It suffices to check them for $f=c(x)$ with $x\in X$. The first is clear, and the second holds because at most one of the numbers $c(x)_n$ is not $0$.

For the third let $x=m\in\mathbb N$. Then the left side is the number of the sets $C_\alpha$ and $G$ that contain $m$, and the right side is the number of the sets $C_\beta$ and $F$ that contain $m$. The sets $C_\alpha$ and $G$ are disjoint, so the left side is at most $1$. If it is $1$, then $m\in C_\alpha$ or $m\in G\subseteq C_\beta$. In the first case $m\in C_\beta$ or $m\in C_\alpha\setminus C_\beta\subseteq F$. So the right side is at least $1$.

If $x$ is an index $\gamma$, then the sums are $0$, and $\gamma\le\alpha$ implies $\gamma\le\beta$. $\blacksquare$
