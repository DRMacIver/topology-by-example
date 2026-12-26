---
name: Closures in a level refinement
kind: general
concerns:
  properties: [countable-tightness, t1]
status: lean
lean: TopologyByExample.LevelRefinement.closure_iff
references:
  - source: njamcul-pavlovic-2023-ideal-expansion
    locator: 'Preprint, §2, p. 2'
    note: 'Closure in the topology associated with an ideal.'
---
## Statement

Let $Y$ be a space and $h:Y\to\mathbb N$. Use the
[level refinement](../families/level-refinements/index.md) on $Y$.
Thus the small sets meet every level in finitely many points and admit
point-finite families of open neighbourhoods in $Y$ indexed by their
points. The basic opens of $X_h$ are the differences $U\setminus S$
for $U$ open in $Y$ and $S$ small.

For $A\subseteq X_h$, a point $p$ belongs to the closure of $A$ in $X_h$
if and only if $p\in A$ or $U\cap A$ is not small for every open
neighbourhood $U$ of $p$ in $Y$.

## Proof

*The stated condition puts $p$ in the closure.*
This is immediate for $p\in A$. Otherwise every basic neighbourhood
$U\setminus S$ meets $A$, since $U\cap A$ cannot be a subset of the
small set $S$.

*Closure in $X_h$ implies the condition.*
If $p\notin A$ and $U\cap A$ were small for some open neighbourhood
$U$ of $p$ in $Y$, then $U\setminus(U\cap A)$ would be a neighbourhood
of $p$ in $X_h$ disjoint from $A$. $\blacksquare$
