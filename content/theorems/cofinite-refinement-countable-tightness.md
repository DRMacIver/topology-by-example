---
name: Countable tightness and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.CofiniteRefinement.countablyTightSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ has [countable tightness](../properties/countable-tightness.md) if and only if $X$ does.

## Proof

Write $S_x$ for the set of points belonging to every neighbourhood of $x$
in $X$. If $A$ misses $S_x$, then $x$ belongs to the closure of $A$ in $X$
exactly when it does in $R(X)$. Indeed, for any finite $F$, each point
of $A\cap F$ can be excluded by an original neighbourhood of $x$. Intersect
these neighbourhoods to exclude all of $A\cap F$ at once.

Suppose $X$ has countable tightness and $x$ lies in the refined closure
of $A$ but outside $A$. If $A\cap S_x$ is infinite, any countably infinite
subset meets every refined neighbourhood of $x$. Otherwise deleting
$A\cap S_x$ leaves a set whose original closure contains $x$, since only
finitely many points were deleted. Take a countable witness in that set
and apply the first paragraph.

Conversely, suppose $R(X)$ has countable tightness and $x$ lies in the
original closure of $A$. A point in $A\cap S_x$ suffices on its own.
If there is none, take a countable witness in the refinement, which
also works in $X$. $\blacksquare$
