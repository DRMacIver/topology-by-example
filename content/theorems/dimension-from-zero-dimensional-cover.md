---
name: Covering dimension from a cover by zero-dimensional subspaces
kind: general
concerns: {properties: [second-countable, completely-normal, zero-dimensional, finite-dimensional]}
status: lean
lean: TopologyByExample.ChartDimension.dimension_of_pieces
references:
- {source: engelking-dimension-1978, locator: "Corollary 3.1.18, p. 215", note: "for hereditarily normal spaces covered by n+1 subspaces of covering dimension at most zero"}
---
## Statement

Let $X$ be [second countable](../properties/second-countable.md)
and [completely normal](../properties/completely-normal.md). If
$n+1$ [zero-dimensional](../properties/zero-dimensional.md)
subspaces cover $X$, then $X$ has
[covering dimension](../properties/dim-at-most-one.md)
$\dim X\le n$.

## Proof

Write $X=\bigcup_{i=0}^n S_i$ for such a cover.
Given $n+1$ pairs of disjoint closed sets, find a partition
for pair $i$ missing $S_i$. The partitions then have empty
intersection, so the [partition criterion](partitions-imply-covering-dimension.md)
applies.

To do this for one pair $A,B$ and subspace $S$, choose closed
neighbourhoods $F,G$ of $A,B$ with $F\cap G=\varnothing$.
The space $S$ is Lindelöf and zero-dimensional, so the traces
of $F,G$ on $S$ can be separated by complementary clopen sets
$P,Q$ in $S$. Indeed, cover $S$ by clopen sets each missing one
trace, take a countable subcover, and subtract from each member
the finitely many earlier members. Grouping the resulting disjoint
clopen sets gives the desired separation.

Now $A\cup P$ and $B\cup Q$ are separated in $X$. The relative
clopenness gives $P\cap\overline Q=Q\cap\overline P=\varnothing$.
Also $P$ misses the neighbourhood $G$ of $B$, and $Q$ misses the
neighbourhood $F$ of $A$. Complete normality supplies disjoint
open sets containing $A\cup P$ and $B\cup Q$, whose union covers
$S$ as required. $\blacksquare$
