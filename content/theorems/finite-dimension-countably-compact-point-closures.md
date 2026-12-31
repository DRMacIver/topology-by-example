---
name: 'Multiplicity over compact second countable images when point closures are countably compact'
kind: general
concerns:
  properties: [meta-lindelof, finite-dimensional, second-countable, compact, countably-compact]
status: lean
lean: TopologyByExample.Escape.compact_image_of_points
---
## Statement

Let $X$ be [meta-Lindelöf](../properties/meta-lindelof.md)
with [covering dimension](../properties/finite-dimensional.md) at
most $d$. Suppose each singleton closure is
[countably compact](../properties/countably-compact.md).
Let $f:M\to X$ be continuous with $M$ compact and second countable.
For any open neighbourhood assignment $x\mapsto W_x$ there are
finitely many open sets covering $f(M)$, each contained in some
$W_x$, with multiplicity at most $(d+1)(d+2)$ on all of $X$.

## Proof

In the [proof by successive closed subsets of the domain](finite-dimension-compact-images.md),
a point-countable open refinement yields a countable family of
assigned neighbourhoods covering $\overline{f(M)}$. Write $D_n$
for the part of this closure missed by the first $n$ members.
For each $x$, the sets $D_n\cap\overline{\{x\}}$ are decreasing,
relatively closed and have empty intersection. Thus some $D_n$
misses $\overline{\{x\}}$ by countable compactness.

This is the only step in the argument requiring countable
metacompactness there. The same choice of disjoint closed sets
now bounds the number of nonempty layers by $d+2$, and each layer
adds at most $d+1$ to the multiplicity. $\blacksquare$
