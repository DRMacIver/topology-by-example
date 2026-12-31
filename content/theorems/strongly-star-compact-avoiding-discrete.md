---
name: Retaining uncountably many real values while avoiding a discrete subspace
kind: general
concerns: {properties: [strongly-star-compact, sigma-discrete, functionally-countable]}
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.exists_closed_avoiding_discrete
---
## Statement

Let $X$ be [strongly star-compact](../properties/strongly-star-compact.md),
$f:X\to\mathbb R$ continuous and $F\subseteq X$ closed with $f(F)$
uncountable. For each [discrete](../properties/discrete.md) subspace
$D$ of $X$, there is a closed subset of $X$ contained in $F\setminus D$
on which $f$ still takes uncountably many values.

## Proof

For each $a\in D$ choose an open set $U_a$ with $U_a\cap D=\{a\}$.
Put
$$
A=F\cap D,\qquad G=F\setminus\bigcup_{a\in D}U_a.
$$
Then $G$ is closed in $X$ and misses $D$.

Every limit point $t$ of $f(A)$ belongs to $f(G)$. Indeed, take
$x_n\in A$ with $f(x_n)\to t$ and $f(x_n)\ne t$ for every $n$.
The values $f(x_n)$ form an infinite set, so $(x_n)$ has
[a cluster point](strongly-star-compact-sequence-cluster-points.md) $z$.
Then $z\in F$ and $f(z)=t$ by continuity and uniqueness of the cluster
point of a convergent real sequence. If $z$ lay in some $U_a$, infinitely
many $x_n$ would equal $a$, forcing $f(a)=t$. This is impossible.
Thus $z\in G$.

Consequently $T=\overline{f(A)}$ has at most countably many points
outside $f(G)$. Each such point is isolated in $T$, and distinct
isolated points require distinct members of a countable base for $T$.

Write the open set $\mathbb R\setminus T$ as a countable union of closed
intervals with rational endpoints. For each such interval $I$, the set
$F\cap f^{-1}(I)$ is closed and misses $D$. The images of these sets
together with $f(G)$ cover all but countably many points of $f(F)$.
At least one of the images is therefore uncountable. $\blacksquare$
