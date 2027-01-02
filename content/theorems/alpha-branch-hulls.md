---
name: 'Closed covers detecting $\alpha_2$ on branches'
kind: general
concerns:
  properties: [alpha-2]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.two_iff_closed_hulls
---
## Statement

Let $T\subseteq 2^{\mathbb N}$. Write $[p]$ for the cylinder of
all paths extending a finite binary string $p$. A row of nodes is
*admissible* if it is infinite and each $x\in T$ belongs to only
finitely many of its cylinders.

The compactified [Ψ-space](../families/psi-spaces/index.md) of the
branches of $T$ has [$\alpha_2$](../properties/alpha-2.md) exactly
when, for every sequence $S_n$ of admissible rows, there are
increasing closed sets $K_j\subseteq 2^{\mathbb N}$ covering $T$
such that
$$
\{p\in S_n:[p]\cap K_j=\varnothing\}
\quad\text{is infinite for every }n,j.
$$

## Proof

By [convergence at infinity](compact-psi-convergence.md) and the
[injection test](alpha-injection-test.md), $\alpha_2$ asks for
a single admissible set $B$ meeting every row infinitely.

*From a selection to closed sets.* Given $B$, put
$$
K_j=2^{\mathbb N}\setminus\bigcup\{[p]:p\in B,\ |p|\ge j\}.
$$
These sets cover $T$ and omit all the required cylinders because
only finitely many strings have length below $j$.

*From closed sets to a selection.* At stage $j$ choose from each
$S_n$ for $n\le j$ a node of length at least $j$ whose cylinder
misses $K_j$. The resulting set meets every row infinitely. A
label in $K_j$ misses all choices from stage $j$ onwards. $\blacksquare$

The criterion yields a [simultaneous category obstruction](alpha-branch-meagre.md).
