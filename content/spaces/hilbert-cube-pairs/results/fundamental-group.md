---
name: The fundamental group records the ordering
status: lean
lean: TopologyByExample.HilbertPairs.fundamentalGroup
order: 3
---
## Statement

At every basepoint of $X$ the fundamental group is isomorphic to
$\mathbb Z/2\mathbb Z$.

## Proof

Choose an ordering of the basepoint. Lift each loop from this
ordering to the [double cover](double-covering.md) and record
whether its endpoint is the same ordering or the reverse.
Homotopy lifting makes this well defined on loop classes.
Concatenation adds the two values modulo two, since swapping
the entries commutes with projection.

The [contractible covering space](contraction.md) is path connected,
so a path joining the two orderings projects to a loop realising
the swap. A loop that preserves the ordering lifts to a loop, which
contracts there. Projecting this contraction proves injectivity. $\blacksquare$
