---
name: Compact sets in the cocompact topology
order: 2
status: lean
lean: TopologyByExample.Escaping.Dual.compact_iff
---
## Statement

The compact subsets of $I$ for
the cocompact topology $Y'$ are precisely the closed subsets of the
[auxiliary space](auxiliary-space.md) $Y$.

## Proof

The space $Y$ is locally compact since it is Hausdorff with a compact
open neighbourhood at each point. Every open set of $Y'$ is open in $Y$, since compact sets in $Y$
are closed. Let $A$ be a nonempty closed subset of $Y$ and cover
it by open sets of $Y'$. Take one nonempty member of this cover.
It leaves uncovered only the intersection of $A$ with a compact
subset of $Y$. That intersection is compact in $Y$, so finitely
many further members suffice. The empty set is compact as well.

Conversely let $A$ be compact in $Y'$ and $x\notin A$. For each
$y\in A$ choose a compact neighbourhood $K_y$ of $x$ in $Y$ missing
$y$. The complements of these neighbourhoods form an open cover
of $A$ in $Y'$. A finite subcover gives a finite intersection of
the $K_y$ disjoint from $A$. This is a neighbourhood of $x$ in $Y$,
as required. $\blacksquare$
