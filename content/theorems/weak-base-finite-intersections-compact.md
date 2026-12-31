---
name: 'Finiteness of subsets of relatively compact sets from finite traces on weak basic sets'
kind: general
concerns:
  properties: [weakly-first-countable]
status: lean
lean: TopologyByExample.RadialMore.Weak.detection
---
## Statement

Let $X$ be [weakly first countable](../properties/weakly-first-countable.md).
Suppose every open cover of $X$ has a finite subfamily covering $K\subseteq X$.
There are decreasing sequences $B_n(x)$, one at each $x\in X$, such that
every open neighbourhood of $x$ contains some $B_n(x)$ and
$$
S\subseteq K,\qquad (\forall x\in X)(\exists n)\ |S\cap B_n(x)|<\infty
\quad\Longrightarrow\quad S\text{ is finite}.
$$

## Proof

Fix decreasing weak bases $D_n(x)$. For $B_n(x)$ take the intersection
of the open sets containing $D_n(x)$. These sets decrease and refine
the open neighbourhoods of $x$.

Suppose $S$ satisfies the displayed condition. For every $T\subseteq S$
the set
$$Z_T=\bigcup_{z\in T}\overline{\{z\}}$$
is closed. Indeed, if $x\notin Z_T$, choose $n$ with $T\cap B_n(x)$ finite.
Whenever $D_n(x)$ meets $\overline{\{z\}}$, every open set containing
$D_n(x)$ contains $z$, so $z\in B_n(x)$. Thus only finitely many of
these closures meet $D_n(x)$. Their union is closed and misses $x$.
Some later $D_m(x)$ misses their union, so it misses $Z_T$. By the
weak base criterion $X\setminus Z_T$ is open.

For each $x$ choose $n$ with $S\cap B_n(x)$ finite and set
$T=S\setminus B_n(x)$. Then $x\notin Z_T$ since every open set
containing $D_n(x)$ contains $x$. Hence $X\setminus Z_T$ is an open
neighbourhood of $x$ meeting $S$ only finitely. Finitely many of
these neighbourhoods cover $K$, so $S$ is finite. $\blacksquare$
