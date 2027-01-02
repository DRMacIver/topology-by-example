---
name: 'Splitting countably many sets at once with $\mathfrak d$ splitters'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Coded.simultaneous
---
## Statement

A set *splits* an infinite $A\subseteq\mathbb N$ if both it and
its complement meet $A$ infinitely. Write $\mathfrak d$ for the
[dominating number](bounding-dominating-splitting-numbers.md),
regarded as an initial ordinal.

There is a family $(S_\xi)_{\xi<\mathfrak d}$ of subsets of
$\mathbb N$ such that for any sequence of infinite subsets of
$\mathbb N$ a single $S_\xi$ splits every member.

## Proof

Choose functions $f_\xi$ such that every function from $\mathbb N$
to $\mathbb N$ is eventually strictly less than some $f_\xi$.
For each $\xi$ partition the natural numbers into intervals
$[b_k,b_{k+1})$ starting at $b_0=0$, where
$b_{k+1}>\max\{b_k,f_\xi(b_k)\}$. Let $S_\xi$ be the union
of the even-numbered intervals.

Given infinite $A_n$, let $g(m)$ be the largest of the $m$-th
elements of $A_0,\ldots,A_m$ in increasing order, counting from zero.
Take $\xi$ with $g<f_\xi$ eventually. Fix $n$. For all sufficiently
large $k$ we have $n\le b_k$, and the $b_k$-th element of $A_n$ is
at least $b_k$ and at most $g(b_k)<b_{k+1}$. Thus $A_n$ meets
every sufficiently late interval, as required. $\blacksquare$
