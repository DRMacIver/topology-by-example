---
name: The KC property and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: kc-space
status: lean
lean: TopologyByExample.AlexandroffDuplicate.kcSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of a space
$X$ is [KC](../properties/kc-space.md) if and only if $X$ is KC.

## Proof

The inner copy is homeomorphic to $X$, and the KC property passes to subspaces.

Conversely, suppose $X$ is KC and let $K$ be compact in the duplicate.
Each outer point outside $K$ is isolated. For an inner point over $x$ outside
$K$, first remove the outer point over $x$ from $K$. The remaining set is
compact since the removed singleton is open. Its projection is therefore
closed in $X$ and misses $x$. The inverse image of the complement of this
projection, with the outer point over $x$ removed, is an open neighbourhood
of the inner point disjoint from $K$. $\blacksquare$
