---
name: Chain of copies along a thick family
aliases: [chain filter]
topics: [basics, separation]
summary: Copies of a space indexed by the integers, glued along a thick family, with one or two added points that all copies approach.
---
## Definition

Let $Z$ be a space, let $I$ be a set, and let $(z_{i,l})$ with $(i,l)\in I\times\{0,1\}$ be a [thick family](thick-family.md) in $Z$. A *chain filter* for this family is a filter $\mathcal F$ on $Z$ with the following properties.

1. The interior of every member of $\mathcal F$ belongs to $\mathcal F$.
2. Every member of $\mathcal F$ contains the closure of a member of $\mathcal F$.
3. Every $O\in\mathcal F$ contains $z_{i,l}$ for all but countably many pairs $(i,l)$.
4. For every $O\in\mathcal F$ the complement of $\{z_{i,l}:z_{i,1-l}\notin O\}$ belongs to $\mathcal F$.

The filter $\{Z\}$ always has these properties.

Let $A\subseteq\{-\infty,+\infty\}$. Take a copy $Z_n$ of $Z$ for every $n\in\mathbb Z$, and let $\kappa_n\colon Z\to Z_n$ be the canonical bijection. For all $n\in\mathbb Z$ and $i\in I$ identify the point $\kappa_n(z_{i,1})$ with the point $\kappa_{n+1}(z_{i,0})$. The **chain** $C_A(Z)$ consists of the resulting set and the points of $A$, which are called *apices*. A set $U\subseteq C_A(Z)$ is open if

- $\kappa_n^{-1}(U)$ is open in $Z$ for all $n\in\mathbb Z$,
- if $+\infty\in U$, then $\kappa_n^{-1}(U)\in\mathcal F$ for all sufficiently large $n$, and
- if $-\infty\in U$, then $\kappa_n^{-1}(U)\in\mathcal F$ for all sufficiently small $n$.

These sets form a topology. For $\mathcal F=\{Z\}$ the second condition says that $U$ contains $Z_n$ for all sufficiently large $n$. So the copies converge to the apices.

## Basic properties

- The points $z_{i,l}$ are different. So the maps $\kappa_n$ from $Z$ to $C_A(Z)$ are injective, and they are continuous. The image of $\kappa_n$ is also denoted by $Z_n$.
- The points $\kappa_n(z_{i,l})$ are called *glued points*. Each of them lies in exactly two copies, and these are consecutive. All other points of a copy lie in no other copy. If $|m-n|\ge2$, then $Z_m$ and $Z_n$ are disjoint.
- Let $O,P\in\mathcal F$ and $n\in\mathbb Z$. By the third property and since $I$ is uncountable, there is $i\in I$ with $z_{i,1}\in O$ and $z_{i,0}\in P$. So $\kappa_n(O)$ and $\kappa_{n+1}(P)$ have a common point.
- In particular every neighbourhood of an apex contains points of copies.
