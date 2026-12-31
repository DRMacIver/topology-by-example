---
name: 'Ultrafilters with small support on countably paracompact $\Delta$-spaces'
kind: general
concerns:
  properties: [countably-paracompact, delta-set-space, below-measurable]
status: lean
lean: TopologyByExample.DeltaSetSpace.avoids
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[$\Delta$-space](../properties/delta-set-space.md).
Suppose an [ultrafilter](../glossary/filter-and-ultrafilter.md) $p$ on $X$
converges to no point and contains a set $C$ of cardinality
[below every measurable cardinal](../properties/below-measurable.md).
There is a countable open cover of $X$ with no member in $p$.

## Proof

Suppose otherwise. Use the [maximal closed family argument](countably-paracompact-maximal-closed-obstruction.md)
to obtain $q$. This ultrafilter is countably complete. Indeed, suppose
$(S_n)$ is a decreasing sequence in $q$ with empty intersection.
Choose open sets $V_n\supseteq S_n$ with empty intersection using the
$\Delta$ property. For each $n$ the closed set $X\setminus V_n$
lies outside $q$, so is contained in an open set outside $q$.
These open sets cover $X$, a contradiction. Thus any countable
intersection of members belongs to $q$, since otherwise the successive
finite intersections with the complement of the full intersection would
give such a decreasing sequence.

Choose an open neighbourhood $U_x\notin p$ at each $x$.
The power set of $C$ also has size below every measurable cardinal,
since measurable cardinals are strong limits. Hence the image of
$q$ under $x\mapsto U_x\cap C$ is principal. Choose $E\in q$ on
which this trace is constant. The open set $\bigcup_{x\in E} U_x$
has this same trace on $C$ and therefore lies outside $p$. Yet it
contains $E$ and is open, so it belongs to $q$ and hence to $p$,
a contradiction. $\blacksquare$
