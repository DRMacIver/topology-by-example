---
name: 'A sequence of grid covers without a Menger selection'
order: 7
when: [grid]
status: lean
lean: TopologyByExample.Canjar.RowLarge.not_menger
---
## Statement

An ultrafilter containing the iterated cofinite filter fails Menger
selection.

## Proof

For each $n$ take the increasing open sets
$$
 U_{n,m}=\{D\in p:D\cap([n,\infty)\times[0,m])\ne\varnothing\}.
$$
They cover $p$, since every member meets the vertical tail
$[n,\infty)\times\mathbb N$. A finite choice in each cover is
contained in a single $U_{n,m_n}$. The union of the corresponding
rectangles meets each vertical line $\{i\}\times\mathbb N$ in a finite
set, since only $n\le i$ can contribute. The complement of this union
belongs to $p$ and lies in none of the chosen opens. $\blacksquare$
