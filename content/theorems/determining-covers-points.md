---
name: 'Points of countable pseudocharacter in a determining cover'
kind: general
concerns: {properties: [regular, gdelta-points]}
status: lean
lean: TopologyByExample.DeterminingCover.Cover.points
references:
  - source: gruenhage-michael-tanaka-determining-covers
    locator: 'Section 1, p. 303'
    note: 'The definition of a determining cover.'
  - source: tanaka-determining-covers-and-covering-properties
    locator: 'Section 1, p. 94'
    note: 'The open and closed set formulations of determination.'
---
## Statement

A cover $\mathcal P$ of $X$ is **determining** if a set $U$ is open
whenever $U\cap P$ is relatively open in $P$ for every
$P\in\mathcal P$. Equivalently, one can test closedness on the members
of $\mathcal P$. A cover is **point-countable** if each point belongs
to at most countably many members.

Let $X$ be [regular](../properties/regular.md) with a point-countable
determining cover. If each member has
[$G_\delta$ points](../properties/gdelta-points.md), so does $X$.

## Proof

Fix $x\in X$. For each $P\in\mathcal P$ containing $x$, choose
countably many open neighbourhoods of $x$ in $X$ whose intersection
meets $P$ only at $x$. Altogether we have countably many open sets.
By regularity shrink each to a closed neighbourhood of $x$, and let
$H$ be the intersection of the closed neighbourhoods.

The set $H\setminus\{x\}$ is closed. Its trace on any member through
$x$ is empty, and every other member sees just the trace of $H$.
Now intersect the interiors of the closed neighbourhoods with
$X\setminus(H\setminus\{x\})$. This countable intersection of open
sets is $\{x\}$. $\blacksquare$
