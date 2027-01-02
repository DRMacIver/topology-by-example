---
name: Sequences of open and closed sets that converge to a point
order: 2
status: lean
lean: TopologyByExample.RigidSplit.convergent_sets
---
## Statement

A *cylinder* of length $k$ in $S$ is a set $\{q\in S:\pi(q)_i=c_i\text{ for }i<k\}$ with $c\in X$. It is open and closed.

Let $p\in S$. There is a sequence $(A_n)_{n\in\mathbb N}$ of pairwise disjoint sets in $S\setminus\{p\}$ such that $A_n$ is a cylinder of length $n+2$ and the sets
$$
A^*_m=\{p\}\cup\bigcup_{n\ge m}A_n\qquad(m\in\mathbb N)
$$
are open and closed and form a neighbourhood base at $p$.

Consequently $S$ is first countable and has no isolated points, and every nonempty open set contains a cylinder.

## Proof

Let $x=\pi(p)$.

*The case $x\notin G$.* Let $A_n$ be the set of all $q$ with $\pi(q)_i=x_i$ for $i\leq n$ and $\pi(q)_{n+1}\neq x_{n+1}$. These sets are disjoint. Since $p$ is the only point over $x$, the set $A_m^*$ is the cylinder $\{q:\pi(q)_i=x_i\text{ for }i\le m\}$.

*The case $x\in G$.* Let $p=x^i$. Let $A_n$ be the set of all $q$ with
$$
\pi(q)_k=x_k\text{ for }k<n,\qquad\pi(q)_n\ne x_n,\qquad\pi(q)_{n+1}=x_{n+1}+i .
$$
These sets are disjoint. We show that
$$
A_m^*=\{(z,s)\in S:z_k=x_k\text{ for }k<m,\ s(x)=i\}.
$$
This set is open and closed. The only point over $x$ that belongs to it is $p$. Let $(z,s)\in S$ with $z\neq x$, and let $n$ be the first index with $z_n\neq x_n$. Then $s(x)=\sigma(z+x)=z_{n+1}+x_{n+1}$. So $(z,s)$ belongs to the set on the right if and only if $n\ge m$ and $z_{n+1}=x_{n+1}+i$, that is, if $(z,s)\in A_n$ and $n\ge m$.

*The sets $A_m^*$ form a neighbourhood base.* They are decreasing and compact, and their intersection is $\{p\}$. Let $U$ be an open neighbourhood of $p$. The compact sets $A_m^*\setminus U$ are decreasing with empty intersection, so one of them is empty.

*Consequences.* Cylinders are not empty. So each neighbourhood of $p$ contains a cylinder $A_n$, and $p\notin A_n$. $\blacksquare$
