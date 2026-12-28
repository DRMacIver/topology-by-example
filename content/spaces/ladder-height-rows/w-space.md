---
value: true
status: lean
lean: TopologyByExample.LadderHeights.wSpace
---
## Proof

Fix $x$. For each [row](index.md), take the neighbourhood of $x$
obtained by excluding the row, except that on the row of $x$ we
retain $x$ and every point below it. Also take the complements of
all $C_\delta$ missing $x$. Finite intersections of these
neighbourhoods form a local base.

Each point $y=(r,h)$ misses at most countably many of the listed
neighbourhoods. Only the exclusion of its own row and complements
of sets $C_\delta$ for $\delta\le h$ can miss $y$.
Number those neighbourhoods for each $y$.

At round $n$ play the intersection of all neighbourhoods numbered
at most $n$ for all points previously played by the second player.
This is a finite intersection. Once a reply misses any listed
neighbourhood, the first player imposes that neighbourhood from some
round onwards. Thus every listed neighbourhood eventually contains
all replies, proving convergence to $x$. $\blacksquare$
