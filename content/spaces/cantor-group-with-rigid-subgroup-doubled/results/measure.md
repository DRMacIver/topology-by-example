---
name: Continuous injections do not decrease the measure
order: 4
status: lean
lean: TopologyByExample.RigidSplit.measure_projection
---
## Statement

Let $\mu$ be the invariant probability measure on the compact group $X$. For $E\subseteq S$ let $|E|=\mu(\pi(E))$, where $\mu$ denotes the outer measure if $\pi(E)$ is not measurable. Let $C\subseteq S$ be open and closed, and let $u\colon C\to S$ be continuous and injective.

1. Nonempty open sets $E$ satisfy $|E|>0$. If $D$ is open and closed and $E$ is disjoint from $D$, then $|D\cup E|=|D|+|E|$.
2. We have $|C|\le|u(C)|$.
3. If $u(C)\subseteq C$, then $u(C)=C$.

## Proof

For $t\in X\setminus G$ let $t^0=t^1$ be the only point over $t$.

*Claim A: for an open and closed set $D\subseteq S$ there are only finitely many $t\in X$ such that exactly one of $t^0$ and $t^1$ belongs to $D$.* By the theorem on [convergent sets](convergent-sets.md) every $p\in S$ has a neighbourhood $A_m^*$ that is contained in $D$ or disjoint from $D$. The set $A_m^*\setminus\{p\}$ is a union of cylinders. So for $t\neq\pi(p)$ the set $A_m^*$ contains both
points $t^0$ and $t^1$ or none. Finitely many such neighbourhoods cover $S$. If $t$ is not the projection of one of the finitely many points $p$, then both or none of $t^0$ and $t^1$ belong to $D$.

*Statement 1.* Each nonempty open set contains a cylinder, and its projection is a nonempty open subset of $X$. This proves the first part. If $t\in\pi(D)\cap\pi(E)$, then exactly one of $t^0$ and $t^1$ belongs to $D$. So $\pi(D)\cap\pi(E)$ is finite by claim A, and it has measure $0$. As $\pi(D)$ is compact, it is measurable, and $\mu(\pi(D)\cup\pi(E))=\mu(\pi(D))+\mu(\pi(E))$.

*The induced function.* Let $N$ be the set of all $t\in X$ such that exactly one of $t^0$ and $t^1$ belongs to $C$, or both belong to $C$ and $\pi(u(t^0))\neq\pi(u(t^1))$. In the second case there is an $n$ such that exactly one of these two points belongs to the open and closed set $\{q\in C:\pi(u(q))_n=0\}$. So $N$ is countable by claim A. Let $T=\pi(C)\setminus N$ and define
$$
g\colon X\setminus N\to X,\qquad g(t)=\pi(u(t^0))=\pi(u(t^1))\ \text{ for }t\in T,\qquad g(t)=t\ \text{ for }t\notin\pi(C).
$$

- *The function $g$ is continuous.* On $\pi^{-1}(X\setminus N)$ the map $g\circ\pi$ is equal to $\pi\circ u$ on the open and closed set $C$ and to $\pi$ elsewhere. So it is continuous. The restriction $\pi^{-1}(X\setminus N)\to X\setminus N$ of the closed map $\pi$ is a closed continuous surjection, hence a quotient map.
- *If $t\in G\setminus N$, then $g(t)\in G$.* This is trivial for $t\notin\pi(C)$. For $t\in T$ the points $u(t^0)$ and $u(t^1)$ are different and lie over $g(t)$.
- *If $s\in T\cap G$, $t\in T$ and $s\neq t$, then $g(s)\ne g(t)$.* Otherwise the three different points $u(s^0)$, $u(s^1)$ and $u(t^0)$ would lie over the same element of $X$.
- *For every $c\in X$ the set $\{t\in T:g(t)=c\}$ is countable.* The set $T$ is a $G_\delta$ set, and $\{t\in T:g(t)=c\}$ is closed in $T$, so it is a $G_\delta$ set as well. If it were uncountable, then it would contain two different elements of $G$ by the first property of the [rigid subgroup](rigid-subgroup.md). This contradicts the previous point.

By the second property of the rigid subgroup there is a countable set $A$ that contains $t$, $g(t)$ or $t+g(t)$ for every $t\in X\setminus N$.

*Statement 2.* For $c\in A$ let
$$
P_c=\{t\in T:t+g(t)=c\},\qquad Q_c=c+P_c=g(P_c).
$$
These are $G_\delta$ sets. The set $\pi(C)$ is covered by the sets $P_c$ for $c\in A$ and the countable sets $N$, $A$ and $\{t\in T:g(t)=c\}$ for $c\in A$.

Let $c,d\in A$ and $c\ne d$. We show that $Q_c\cap Q_d$ is countable. Suppose not. Then $P_c$ is uncountable, so it contains some $t\in G$, and $c=t+g(t)\in G$. Moreover there is an $x\in Q_c\cap Q_d\cap G$. Then $x+c\in P_c\cap G$ and $x+d\in P_d$ are different points with $g(x+c)=x=g(x+d)$. This contradicts the third point above.

Countable sets have measure $0$, and $\mu$ is invariant. So
$$
|C|\le\sum_{c\in A}\mu(P_c)=\sum_{c\in A}\mu(Q_c)=\mu\Big(\bigcup_{c\in A}Q_c\Big)\le\mu(\pi(u(C)))=|u(C)| .
$$

*Statement 3.* Suppose that $u(C)$ is a proper subset of $C$. As $u(C)$ is compact, the open set $C\setminus u(C)$ contains a nonempty open and closed set $V$. By statements 1 and 2
$$
|V|+|C|\le|V|+|u(C)|=|V\cup u(C)|\le|C| .
$$
This contradicts $|V|>0$. $\blacksquare$
