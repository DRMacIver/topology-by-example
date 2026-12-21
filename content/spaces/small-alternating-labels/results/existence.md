---
name: A coherent countable model for the alternating group
status: lean
lean: TopologyByExample.SmallAlternating.existence
order: 1
---
## Statement

For $A_5$ there exists a subspace with all the properties in the
[definition](../index.md).

## Proof

Use the [countable construction](../../small-induced-labels/results/existence.md)
with $G=A_5$ and the following additional operation on each pair of current
orbits. Fix representatives $x,y$. For every $g\in G$ for which
$x$ and $gy$ admit a common extension, keep the orbit of their union.
The union still has infinitely many blanks since the common extension
does. There are only finitely many choices of $g$. Adding these orbits
at each step leaves the countability, motion, stabiliser and contraction
arguments unchanged.

The intersection of the least neighbourhoods of the two orbits is
the union of the least neighbourhoods of the retained orbits. Indeed
any common upper bound has a representative extending $x$, and this
must extend some translate of $y$. Each least neighbourhood is compact
since one open set containing its generator covers it. Every compact
saturated set is a finite union of least neighbourhoods, by compactness
and saturation. Intersections of two such sets are therefore compact.
$\blacksquare$
