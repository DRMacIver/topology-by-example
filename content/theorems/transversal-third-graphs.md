---
name: 'Disjoint converging graphs over prescribed sets of column labels'
kind: general
concerns:
  properties: [alpha-4]
status: lean
lean: TopologyByExample.Alpha.Transversal.Third.graphs
---
## Statement

Let $D=\mathbb N^2$, $o=(0,0)$ and $\pi(i,j)=i$. Suppose a
[matrix space](../families/power-alpha-matrices/index.md) on $D$
satisfies the [three bounds and selection conditions](alpha-triple-timing.md)
for ideals $B\subseteq H\subseteq T$ containing the finite sets
and a free [$P$-point](../glossary/p-point.md) ultrafilter $p$.
Thus the [allowed sets](alpha-triple-construction.md) form the
bounding ideal, the space has [$\alpha_4$](../properties/alpha-4.md),
and the cofinite amalgamation and hit requirements hold at $o$.

For every sequence of infinite sets $W_n\in H$ there are pairwise
disjoint countably infinite $S_n\subseteq D$ converging to $o$
such that $\pi$ maps each $S_n$ bijectively onto $W_n$.

## Proof

*Infinite sections.* Write $R_i=\{i\}\times\mathbb N$ for the
standard fibres. Obtain an infinite $V\notin p$ by splitting
$\mathbb N$ into two infinite sets and taking one outside $p$.
For each $n$, the set $W_n\times V$ is allowed. No section
belongs to $p$, and the labels of both the infinite and the
nonempty sections form $W_n\in H\subseteq T$.

As in the [computation of the infinite-intersection ideal](alpha-triple-construction.md),
use the converging rows
$$
 R_0\cup\bigl(R_i\cap(W_n\times V)\bigr),\qquad i\in\mathbb N.
$$
The standard fibres converge to $o$, and the union of these rows
is allowed since $R_0$ is allowed. Cofinite amalgamation gives
$A_n$ converging to $o$ with $A_n\cap R_i$ infinite for every
$i\in W_n$.

*Choosing the graphs.* Enumerate the pairs $(n,i)$ with $i\in W_n$.
At each step choose a point $z_{n,i}\in A_n\cap R_i$ distinct
from the finitely many previous choices. Then
$$
 S_n=\{z_{n,i}:i\in W_n\}
$$
is contained in $A_n$ and so converges to $o$. It has exactly one
point above each $i\in W_n$ and none above any other label.
The choices were distinct across all pairs, giving disjointness.
$\blacksquare$
