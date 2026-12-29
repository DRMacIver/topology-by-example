---
value: true
status: lean
lean: TopologyByExample.RefinedRationalColumns.anticompact
---
Let $K$ be compact. We show that it contains only finitely many
apexes and meets only finitely many columns, each in a finite set.

*The apexes.* They form a [closed discrete set](sigma-closed-discrete.md).
Its intersection with $K$ is compact and discrete, hence finite.

*The columns met by $K$.* Suppose there are infinitely many.
From their indices choose an infinite subset $J$ such that for
each $p_a\in K$ the set $S_a=\{n:a(n)\notin J\}$ belongs to
$\mathcal F$. To do so, treat the finitely many apexes in $K$
one at a time. For $p_a$ take two disjoint infinite subsets of
the current index set. Their inverse images under $a$ are disjoint,
so at least one inverse image lies outside $\mathcal F$. Retain the
corresponding infinite subset. The complement of its inverse image
belongs to $\mathcal F$, and this remains true on passing to any
smaller subset.

The union of the columns indexed outside $J$ and the apexes in $K$
is open, since it contains $U(a,S_a)$ at each such apex. Removing
this open set from $K$ leaves a compact set covered by the columns
$C_i$ for $i\in J$. These are disjoint open sets and each meets
the remainder, contradicting the existence of a finite subcover.

*Inside each column.* The space $Y$ is
[nodec](../../theorems/nowhere-dense-refinement-nodec.md),
Hausdorff and [without isolated points](has-isolated-point.md).
It is therefore
[anticompact](../../theorems/nodec-hausdorff-crowded-imply-anticompact.md).
Each $C_i$ is closed in $X$, so $K\cap C_i$ is a compact subset of
a copy of $Y$ and hence finite. It follows that $K$ is finite.
$\blacksquare$
