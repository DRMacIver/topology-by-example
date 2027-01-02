---
name: Next-element graph space
construction: base
requires: [bounding-number-aleph-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.NextGraphs.Space
  module: TopologyByExample.Spaces.NextGraphs
references:
  - source: miller-tsaban-laver
    locator: 'Definition 2.1 and the paragraph following it, p. 2, and Corollary 4.3 (Nyikos), p. 10'
    note: 'Unbounded towers and their use in separating $\alpha_2$ from $\alpha_1$ on a countable space. The graph construction here also excludes $\alpha_{1.5}$.'
forms:
  subject: the next-element graph space
---
## Definition

Take $X=\mathbb N^2\cup\{p\}$, where $p$ is a new point.
Write $R_n=\{n\}\times\mathbb N$ for the $n$th row.

Assume [$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md).
Then [the tower number also equals $\aleph_1$](../../theorems/bounding-number-aleph-one-implies-tower-number-aleph-one.md).
Write $\omega_1$ for the first uncountable
[ordinal](../../glossary/ordinal-and-cofinality.md).
For each $\xi<\omega_1$, choose an infinite set
$T_\xi\subseteq\mathbb N$ so that $T_\eta\setminus T_\xi$ is finite
whenever $\xi<\eta$ and the [increasing enumerations](../../theorems/unbounded-almost-decreasing-enumerations.md)
$f_\xi$ of these sets form an unbounded family. Thus no single function
eventually dominates every $f_\xi$.

Put
$$
q_\xi(n)=\min(T_\xi\cap[n,\infty)),\qquad
J_\xi=\{(n,k)\in\mathbb N^2:n+k=q_\xi(n)\}.
$$
The graph $J_\xi$ marks one point of each row, at the distance from
$n$ to the next member of $T_\xi$ at or above $n$.

Isolate every grid point. A set $U$ containing $p$ is open precisely
when $A\setminus U$ is finite for every $A\subseteq X$ meeting each
$J_\xi$ in a finite set. This condition persists under enlargement
and finite intersections, so it defines a topology.

## Description

This [countably infinite](countably-infinite.md)
[Hausdorff](t2.md) space has [just one nonisolated point](almost-discrete.md).
It is [Fréchet–Urysohn](frechet-urysohn.md) and satisfies
[$\alpha_2$](alpha-2.md), so it is
[strictly Fréchet–Urysohn](../../theorems/frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).
The disjoint rows converge to $p$ and witness the
[failure of $\alpha_{1.5}$](alpha-1-5.md).
