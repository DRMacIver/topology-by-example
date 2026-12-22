---
name: Shift labels on an incidence ray
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.StageShiftLabels.nonempty}
lean:
  type: TopologyByExample.StageShiftLabels.Space
  module: TopologyByExample.Spaces.StageShiftLabels
forms:
  subject: the space of shift labels on an incidence ray
---
## Definition

Let $G$ be the [shift group](../shift-labels/index.md).
Fix an injection $d:G\to\mathbb N$ and set
$D_n=\{1\}\cup\{g:d(g)\le n\}$. Give the nonempty finite partial
functions $\mathbb N\rightharpoonup G$ the topology of upward sets
under extension.

Take a ray with vertices $v_n$ and edges $e_n$ for $n\in\mathbb N$.
A set of vertices and edges is open if it contains $e_n$ whenever
it contains $v_n$ or $v_{n+1}$. This condition is preserved under
unions and intersections. Give $v_n$ and $e_n$ height $n$.

In the product of the two spaces take the subspace $E$ of pairs
$(f,s)$ such that at height $n$ of $s$ the domain of $f$ lies in
$\{0,\ldots,n\}$ and every two labels $a,b$ of $f$ satisfy
$a^{-1}b\in D_n$. Take the quotient by simultaneous left translation
of all labels by a single group element, leaving $s$ fixed.
Translation preserves the ratio condition and the extension order.

## Description

This [countable](countable.md) space has
[finite open neighbourhoods](locally-finite.md) and is
[metacompact](metacompact.md). Its [fundamental group](results/fundamental-group.md)
contains [an involution](torsion-free-fundamental-group.md).
Its [homology](results/homology.md) is that of a circle.
