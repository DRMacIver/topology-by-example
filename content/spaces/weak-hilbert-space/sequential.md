---
value: false
status: lean
lean: TopologyByExample.WeakHilbert.not_sequentialSpace
---
Let $E_n$ be the span of the first $n$ coordinate vectors, for $n\ge1$,
and put $S_n=\{x\in E_n:\lVert x\rVert=n\}$. Each $S_n$ is compact
in its finite-dimensional norm topology. Its inclusion into the weak
Hausdorff space $H$ is continuous, so $S_n$ is weakly closed.

The union $A=\bigcup_{n\ge1}S_n$ is sequentially closed. A weakly
convergent sequence in $A$, together with its limit, is weakly compact,
hence [norm bounded](results/compact-sets-bounded.md). Its terms lie in
finitely many $S_n$, whose union is closed and contains its limit.

On the other hand, $0\notin A$ and $0\in\overline A$. Given a basic
neighbourhood of zero specified by $m$ functionals, their restrictions
to $E_{m+1}$ have a nonzero vector in their common kernel, by dimension.
Rescale this vector to norm $m+1$. It belongs to $S_{m+1}$ and to the
prescribed neighbourhood. $\blacksquare$
