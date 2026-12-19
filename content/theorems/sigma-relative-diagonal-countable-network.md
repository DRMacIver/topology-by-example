---
name: Countable networks in $\sigma$-relatively compact spaces with a $G_\delta$ diagonal
kind: implication
hypotheses: [sigma-relatively-compact, gdelta-diagonal]
conclusion: countable-network
status: lean
lean: TopologyByExample.GDeltaSpace.network_of_sigmaRelative_diagonal
---
## Statement

A [$\sigma$-relatively compact](../properties/sigma-relatively-compact.md)
space $X$ with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
has a [countable network](../properties/countable-network.md).

## Proof

Write $X=\bigcup_n K_n$, where each open cover of $X$ has a finite
subfamily covering $K_n$ for each $n$. Taking the union of these
finite subfamilies shows that $X$ is Lindelöf. Choose a countable
family of [closed sets separating ordered pairs](lindelof-diagonal-closed-separation.md).

Intersect each $K_n$ with all finite intersections of these closed
sets, including the empty intersection. Given $x$ in an open set $O$,
choose $n$ with $x\in K_n$. The complements of the closed sets
containing $x$, together with $O$, cover $X$. Finitely many members
of this cover suffice to cover $K_n$. Intersecting the corresponding
closed sets with $K_n$ gives one of our sets containing $x$ and
contained in $O$. $\blacksquare$
