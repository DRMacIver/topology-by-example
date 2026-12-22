---
name: Jones chain
aliases: [chain of copies between two points, upper half of a Jones chain]
topics: [basics, separation]
summary: Copies of a space indexed by the integers, glued alternately along two disjoint closed sets, with a point added at each end.
---
## Definition

Let $Y$ be a space and let $H,K\subseteq Y$ be disjoint closed sets. Take the disjoint union of copies $\{n\}\times Y$ of $Y$, for $n\in\mathbb Z$, and for each $k\in\mathbb Z$ identify

- $(2k,h)$ with $(2k+1,h)$ for each $h\in H$, and
- $(2k-1,x)$ with $(2k,x)$ for each $x\in K$.

Write $[n,y]$ for the class of $(n,y)$ and $[n,A]=\{[n,y]:y\in A\}$ for $A\subseteq Y$. The **Jones chain** $J(Y,H,K)$ consists of these classes and two further points $-\infty$ and $+\infty$, its *ends*. A set $U$ is open in $J(Y,H,K)$ if

- for each $n$ the set $\{y\in Y:[n,y]\in U\}$ is open in $Y$,
- if $+\infty\in U$, then $U$ contains $[n,Y]$ for all sufficiently large $n$, and
- if $-\infty\in U$, then $U$ contains $[n,Y]$ for all sufficiently small $n$.

The set $[n,Y]$ is the *level* $n$. The **upper half** $J_+(Y,H,K)$ is the subspace that consists of $+\infty$ and the levels $n\ge0$.

So the levels $n$ and $n+1$ are glued along $H$ if $n$ is even, and along $K$ if $n$ is odd. Call this set $G_n$. Since $H$ and $K$ are disjoint, each class has at most two elements. Two levels whose indices differ by at least $2$ are disjoint.

## Basic properties

- *Levels are closed copies of $Y$.* The map $y\mapsto[n,y]$ is continuous and injective. It is closed: let $C\subseteq Y$ be closed. The set of $y$ with $[m,y]\in[n,C]$ is $C$ if $m=n$, the closed set $C\cap G_{n-1}$ if $m=n-1$, the closed set $C\cap G_n$ if $m=n+1$, and empty otherwise. So the complement of $[n,C]$ is open.
- *Neighbourhoods of a point in one level.* Let $y\notin H\cup K$. The sets $[n,V]$ with $V$ an open neighbourhood of $y$ in $Y\setminus(H\cup K)$ are open, and they form a neighbourhood base at $[n,y]$.
- *Neighbourhoods of a point in two levels.* Let $y\in G_n$, and let $L$ be the other one of the sets $H$ and $K$. The sets $[n,V]\cup[n+1,V]$ with $V$ an open neighbourhood of $y$ in $Y\setminus L$ are open, and they form a neighbourhood base at $[n,y]=[n+1,y]$.
- *Neighbourhoods of the ends.* For $N\in\mathbb Z$ let $T_N$ consist of $+\infty$ and the levels $n\ge N$. The set $T_N$ is closed, because $\{y:[N-1,y]\in T_N\}=G_{N-1}$. It is a neighbourhood of $+\infty$, because it contains the open set that consists of $+\infty$, the set $[N,Y\setminus G_{N-1}]$ and the levels $n>N$. By the definition of the open sets, the sets $T_N$ form a neighbourhood base at $+\infty$. Reversing the order of the levels gives a neighbourhood base of closed sets at $-\infty$. In particular $J_+(Y,H,K)=T_0$ is closed.
- If $Y$ is [T₁](../properties/t1.md), then so is $J(Y,H,K)$, since every point of a level is closed in this level and the ends are closed.
- If $Y$ is [first countable](../properties/first-countable.md), then so is $J(Y,H,K)$, by the neighbourhood bases above.

Every property that passes to closed subspaces passes from $J(Y,H,K)$ to its upper half.
