---
name: The compact sets are those of a finer Hausdorff topology
order: 1
status: lean
lean: TopologyByExample.CubeFaces.compact_sets
---
Let $X'$ be the set $X$ with the following finer topology. A set $U$ is open in $X'$ if $U\cap C$ is open in $C$ and
if $d_n\in U$ implies $z_{n,m}\in U$ for all but finitely many $m$.

## Statement

1. The space $X'$ is [Hausdorff](../../../properties/t2.md) and a [$k_1$-space](../../../properties/k1-space.md).
2. Every compact subset of $X$ is contained in $K_N=C\cup\{z_{n,m}:n<N\}$ for some $N$.
3. The spaces $X$ and $X'$ have the same compact subsets.

## Proof

*Part 1.* Each set $\{z_{n,m}\}$ is open and closed in $X'$. If $O\subseteq C$ is open and closed in $C$, then
$O\cup\{z_{n,m}:d_n\in O\}$ is open and closed in $X'$. These sets separate any two points of $X'$.

The sets $K_N$ are compact in $X'$, as unions of $C$ and finitely many convergent sequences with their limits. Let $A$
be a set such that all $A\cap K_N$ are closed in $X'$. Then $A\cap C$ is closed in $C$. If $d_n\notin A$, then
$K_{n+1}\cap A$ contains only finitely many of the points $z_{n,m}$, and so does $A$. Hence $A$ is closed in $X'$.

*Part 2.* Let $K\subseteq X$ be compact. For each $n$ such that $K$ contains some $z_{n,m}$ choose one such point
$e_n$. For $M\in\mathbb N$ let $D_M$ be the set of all chosen $e_n$ with $n\ge M$. The set $X\setminus D_M$ contains
$C$ and, for each $n$, all but at most one of the points $z_{n,m}$. So $D_M$ is closed in $X$. The open sets
$X\setminus D_M$ increase and cover $X$, so $K\cap D_M=\varnothing$ for some $M$. Then $K\subseteq K_M$.

*Part 3.* A compact subset of $X'$ is compact in the coarser topology of $X$. Conversely let $K\subseteq X$ be
compact. By part 2 it lies in a compact subset $K_N$ of $X'$. So it suffices that $K$ is closed in $X'$. This means
that $K\cap C$ is closed in $C$ and that $d_n\notin K$ implies $z_{n,m}\notin K$ for all but finitely many $m$.

*The convergent sequences.* Let $d_n\notin K$. For $M\in\mathbb N$ let $D_M=\{d_n\}\cup\{z_{n,m}:m\ge M\}$. This set
is closed in $X$, since $C\setminus\{d_n\}$ is dense in every face. The open sets $X\setminus D_M$ increase, and their
union is $X\setminus\{d_n\}\supseteq K$. So $K\cap D_M=\varnothing$ for some $M$.

*The trace on the cube.* Suppose that some $x\in C\setminus K$ belongs to the closure of $K\cap C$. For $l\in\mathbb N$ let
$\kappa_l\colon\mathbb N\to\mathbb N$ be the constant function with value $l$. This is a free coordinate of $F_{n,m}$ for
all $l>m$. Let
$$
  N=\{y\in C:y(\kappa_l)=x(\kappa_l)\text{ for all }l\}.
$$
This set is closed in $C$. Every nonempty relatively open subset of a face $F_{n,m}$ contains a point outside $N$, because we can
change one of the coordinates $\kappa_l$ with $l>m$. So $C\setminus N$ is dense in every face, and every closed subset of
$N$ is closed in $X$.

For a finite set $A$ of coordinates let $[A]$ be the set of all $y\in C$ that agree with $x$ on $A$. The sets
$X\setminus(N\cap[A])$ are open in $X$. They form a directed family, and their union is $X\setminus\{x\}\supseteq K$.
So there is an $A$ with $K\cap N\cap[A]=\varnothing$.

For each $M\in\mathbb N$ choose a point $s_M\in K\cap[A]$ with $s_M(\kappa_l)=x(\kappa_l)$ for all $l<M$. This is
possible, as $x$ belongs to the closure of $K\cap C$. Let $y\in C\setminus N$. Then $y(\kappa_l)\ne x(\kappa_l)$ for
some $l$, and the neighbourhood $\{w:w(\kappa_l)=y(\kappa_l)\}$ of $y$ contains $s_M$ only for $M\le l$. So every
point outside $N$ has a neighbourhood that contains $s_M$ for only finitely many $M$. Let $D_M$ be the closure of
$\{s_i:i\ge M\}$ in $C$. It follows that $D_M\subseteq N\cup\{s_i:i\ge M\}$.

*The sets $D_M$ are closed in $X$.* We show that $C\setminus D_M$ is dense in every face. A nonempty relatively open
subset $G$ of a face contains a point $y\notin N$. Then $y$ has a neighbourhood in $C$ that misses $N$ and contains
only finitely many of the points $s_i$. Its intersection with $G$ is infinite, since faces have no isolated points. So
it contains a point outside $D_M$.

The open sets $X\setminus D_M$ increase with $M$. They cover $K$. Otherwise there is a point $y\in K$ that lies in all
$D_M$. Then $y\in[A]$, as $[A]$ is closed. So $y\notin N$, and hence $y=s_i$ for infinitely many $i$. But then
$y(\kappa_l)=x(\kappa_l)$ for all $l$, so $y\in N$, a contradiction. By compactness $K\cap D_M=\varnothing$ for some
$M$. But $s_M\in K\cap D_M$. This is a contradiction. $\blacksquare$
