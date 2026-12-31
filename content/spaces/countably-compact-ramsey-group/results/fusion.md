---
name: 'Meeting all finite families on a single triangle'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.fuse_triangle
order: 4
---
## Statement

Suppose $\mathcal A$ is countable and [good](masks.md), and the
range of each row of $x:D\to K$ is controlled by $\mathcal A$.
Suppose $S\subseteq\mathbb N$ is infinite and $x_{ij}$ tends to
zero cofinitely on the pairs $i<j$ in $S$. There is an infinite
$M\subseteq S$ such that
$\mathcal A\cup\{\Delta(x,M)\}$ is good.

## Proof

Exhaust $\mathcal A$ by increasing finite subfamilies with unions
$H_n$. Begin with $S_0=S$. At step $n$ choose $b_n\in S_n$. Let
$P$ be $H_n$ together with the ranges of all rows $i\le b_n$.
This is [controlled and therefore free](masks.md).

Set $x_{ij}$ to zero off the pairs $i<j$ in $S$ for the purpose of
the [triangle lemma](interpolation.md). Obtain an infinite
$L_n\subseteq S_n$ for which $P\cup\Delta(x,L_n)$ is free. Take
$S_{n+1}$ to be an infinite tail of $L_n$ above $b_n$.

Put $M=\{b_n:n\in\mathbb N\}$. For each $n$, every pair from $M$
begins at or before $b_n$ or lies entirely in $L_n$. Thus
$H_n\cup\Delta(x,M)$ is contained in the free set obtained at step
$n$. This proves goodness. $\blacksquare$
