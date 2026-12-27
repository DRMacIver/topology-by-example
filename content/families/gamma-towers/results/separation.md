---
name: 'Separating families of intervals'
order: 8
status: lean
lean: TopologyByExample.GammaTowers.Chain.completelyNormal_iff
---
## Statement

The space $X(C)$ is [completely normal](../../../properties/completely-normal.md)
if and only if every two families of basic intervals with disjoint
unions have a [separator](../index.md). Intervals within either
family may overlap.

## Proof

*Sufficiency.* Take separated sets $F,H$. For each ordinal
in $F$ take an interval ending there and missing $H$, and
do the same with the two sets interchanged. This is possible
since each set misses the closure of the other. Intervals on
opposite sides cannot meet, as otherwise the smaller of their
upper endpoints would lie in both.

Choose a separator $Z$. To the first union of intervals adjoin
the integers of $Z$ and to the second those outside $Z$.
Both sets are open, since for each interval a sufficiently high
cutoff omits its finite set of exceptions. They are disjoint.
Remove $\overline H$ from the first and $\overline F$ from the
second, then add the integer points of $F$ and $H$ to their
respective sides. This gives disjoint open neighbourhoods.

*Necessity.* Two disjoint unions of basic intervals are
disjoint open sets in the ordinal subspace, hence separated
as subsets of $X(C)$. Take disjoint open neighbourhoods
$U,V$. For each interval on the first side the complement
of $U$ in its [compact lift](lifts.md) is compact and consists
only of isolated points, so is finite. The same holds on the
second side with $V$. Thus $U\cap\mathbb N$ is a separator. $\blacksquare$
