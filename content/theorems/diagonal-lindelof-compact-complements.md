---
name: Lindelöf complements of compact sets from a $G_\delta$ diagonal
kind: general
concerns:
  properties: [lindelof, gdelta-diagonal, compact]
status: lean
lean: TopologyByExample.CoverGames.lindelof_compl_of_diagonal
---
## Statement

Let $X$ be a [Lindelöf](../properties/lindelof.md) space with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
For each [compact](../properties/compact.md) subset $K$ of $X$,
the complement $X\setminus K$ is Lindelöf.

## Proof

Choose a [countable family of closed sets separating ordered pairs](lindelof-diagonal-closed-separation.md).
For $x\notin K$, the complements of the members containing $x$ cover
$K$. Finitely many suffice. The intersection of the corresponding
closed sets contains $x$ and misses $K$.

There are only countably many such finite intersections, including
the empty intersection $X$. Those disjoint from $K$ thus express
$X\setminus K$ as a countable union of closed subspaces of $X$,
each Lindelöf. $\blacksquare$
