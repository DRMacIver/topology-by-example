---
name: 'An unbounded family admitting eventually different selections'
kind: general
status: lean
lean: TopologyByExample.Alpha.TransversalScale.exists_small_family
---
## Statement

There is an [unbounded](bounding-dominating-splitting-numbers.md) family
$S\subseteq\mathbb N^{\mathbb N}$ of strictly increasing functions with
$|S|\le\mathfrak b$ such that, for every sequence of infinite sets
$M_n\subseteq\mathbb N$, one can choose $m(n)\in M_n$ with
$m(n)\ne f(n)$ for all sufficiently large $n$ for each $f\in S$.

## Proof

Write $u<^*v$ if $u(n)<v(n)$ for all sufficiently large $n$.
The [bounding and dominating numbers](bounding-dominating-splitting-numbers.md)
satisfy $\mathfrak b\le\mathfrak d$.

*The case $\mathfrak b=\mathfrak d$.* Choose a dominating family of length
$\mathfrak b$. Apply the [bounding scale construction](bounding-scales.md)
to its enumeration. At each stage take a strictly increasing function
above the corresponding member and above a common eventual bound for all
earlier stages. This gives a dominating, hence unbounded, family
$S=\{f_i\mid i<\mathfrak b\}$ increasing strictly for $<^*$.

Given $(M_n)$, start with $i_0=0$. Choose $p_k(n)\in M_n$ above
$f_{i_k}(n)$ for every $n$, then take $i_{k+1}$ with
$p_k<^*f_{i_{k+1}}$, using domination of $p_k+1$. The indices $i_k$
increase strictly and have an upper bound below $\mathfrak b$. Indeed,
some $f_j$ dominates $n\mapsto\max_{k\le n}f_{i_k}(n)$, so $i_k\le j$
for all $k$. Put $\delta=\sup_k i_k$.

Take $m(n)$ to be the largest element of $M_n$ below $f_\delta(n)$ if
one exists, and any element otherwise. For each fixed $k$, eventually
$$
f_{i_k}(n)<p_k(n)\le m(n)<f_\delta(n),
$$
since $p_k<^*f_{i_{k+1}}\le^*f_\delta$. Consequently $f_i<^*m$ for
$i<\delta$ and $m<^*f_i$ for $i\ge\delta$.

*The case $\mathfrak b<\mathfrak d$.* Take
[unbounded increasing enumerations](unbounded-almost-decreasing-enumerations.md)
$f_i$ of infinite sets $T_i\subseteq\mathbb N$ for $i<\mathfrak b$,
with $T_j\setminus T_i$ finite whenever $i<j$. Use $S=\{f_i\mid i<\mathfrak b\}$.

Choose $0=a_0<a_1<\cdots$ so that $[a_k,a_{k+1})$ meets $M_n$ for
every $n\le k$. Some $T_i$ misses infinitely many of these intervals.
Otherwise, for each $i$ there is $K$ such that $T_i$ meets every interval
from $K$ onwards. Then
$$
f_i(n)<a_{K+n+1}\le a_{2n+1}\qquad(n\ge K),
$$
contradicting unboundedness.

For this $i$ every $M_n\setminus T_i$ is infinite. Take a common eventual
bound $g$ for the fewer than $\mathfrak b$ functions $f_j$ with $j<i$.
Choose $m(n)\in M_n\setminus T_i$ above $g(n)$. It eventually exceeds
each earlier $f_j$. For each $j\ge i$ the values $f_j(n)$ eventually
belong to $T_i$, so $m$ is eventually different from $f_j$ as well.
$\blacksquare$
