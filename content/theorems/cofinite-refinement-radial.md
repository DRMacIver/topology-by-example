---
name: Radiality and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: radial
status: lean
lean: TopologyByExample.CofiniteRefinement.radialSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [radial](../properties/radial.md) if and only if $X$ is.

## Proof

Let $S_x$ be the intersection of the original neighbourhoods of $x$.
For $x$ in the refined closure of $A$ but outside $A$, infinitely many
points of $A\cap S_x$ give an injective ordinary sequence converging to
$x$ in $R(X)$. If $A\cap S_x$ is finite, then $x$ belongs to the original
closure of $A\setminus S_x$. Under radiality of $X$, choose a well-ordered
sequence in this difference converging to $x$. Every value is excluded by
some neighbourhood of $x$. Finitely many excluded values can therefore be
avoided on a single tail, so the sequence converges in $R(X)$.

In reverse, given $x$ in the original closure of $A$, a point of $A\cap S_x$
gives a constant witness. If the intersection is empty, the
[finite exclusion argument](cofinite-refinement-countable-tightness.md)
puts $x$ in the refined closure. A well-ordered sequence converging in
$R(X)$ also converges in $X$. $\blacksquare$
