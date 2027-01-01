---
name: 'Borel bounds characterize $\alpha_1$ and $\alpha_{1.5}$ on compactified branches'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, hurewicz]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.one_iff_borel
---
## Statement

Given $T\subseteq 2^{\mathbb N}$, let $K(T)$ be the
[one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) of its branches.
The following are equivalent.

1. $K(T)$ has [$\alpha_1$](../properties/alpha-1.md).
2. Every Borel map $T\to\mathbb N^{\mathbb N}$ has
   [eventually bounded](bounding-dominating-splitting-numbers.md) range.

The set $T$ need not be Borel. The second condition
is also [Borel Hurewicz selection](borel-selection-images.md).

## Proof

Write $[p]$ for the cylinder of a finite binary string $p$ and
$A_x$ for all initial segments of $x$. By
[convergence in the compactification](compact-psi-convergence.md)
and the [injection test](alpha-injection-test.md), we need only
test rows of nodes meeting each $A_x$ for $x\in T$ finitely.
Write $B\perp T$ for this finite-intersection condition on a set
$B$ of nodes.

*From $\alpha_1$ to bounds.* The first condition
[implies](alpha-1-implies-alpha-1-5.md)
[$\alpha_{1.5}$](../properties/alpha-1-5.md), which suffices for
this direction. To obtain the second condition we may
[test lower semicontinuous coordinates](lower-semicontinuous-borel-bounds.md).
Fix such a map $g$. For each $i,m$, partition the relative open
set
$$
U_{i,m}=\{x\in T:g(x)(i)>m\}
$$
into the nonempty relative cylinders $[p]\cap T\subseteq U_{i,m}$
minimal in prefix length along each path.

In row $j$, for every $i\le j$ and $m$, replace each of these
strings $p$ by **all** its extensions at length $L(j,m,|p|)$.
Choose $L$ injective with $L(j,m,t)\ge\max(m,t)$. Write $S_j$ for
the set of resulting nodes. The rows are pairwise disjoint by
their lengths. For $x\in T$ each pair $i,m$ contributes at most one
hit along $A_x$, and only when $i\le j$ and $m<g(x)(i)$. Thus
$S_j\perp T$, and moreover
$$
i\le j,\quad m<g(x)(i)\quad\Longrightarrow\quad
\exists p\in S_j\cap A_x,\quad |p|\ge m.
$$

There is $B\perp T$ with $S_j\setminus B$ finite for infinitely
many $j$. If infinitely many rows are finite use $B=\varnothing$,
and otherwise apply $\alpha_{1.5}$ to the infinite rows.
For each $i$ take such a $j\ge i$ and choose $b(i)\ge i$ larger
than all lengths omitted from $S_j$. Once $i$ exceeds every
length in $B\cap A_x$, the displayed implication with $m=b(i)$
forces $g(x)(i)\le b(i)$. This proves the second condition.

*From bounds to $\alpha_1$.* Take rows $S_n\perp T$ and let
$g(x)(n)$ be the greatest length in $S_n\cap A_x$, or zero for
an empty intersection. Each
strict superlevel set is a union of relative cylinders. An eventual
bound $b$ therefore exists. Keep in each row only nodes of length
greater than $b(n)$, omitting finitely many. Each path $A_x$ meets
only finitely many retained rows and meets each finitely. Their
union witnesses $\alpha_1$. $\blacksquare$

The proof shows that $\alpha_{1.5}$ is equivalent to both
conditions. This gives the first row of the
[branch classification](alpha-branch-classification.md).
