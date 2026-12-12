---
name: An Alexandroff duplicate is Hausdorff iff the space is
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: t2
status: lean
lean: TopologyByExample.AlexandroffDuplicate.t2Space_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[Hausdorff](../properties/t2.md) if and only if $X$ is Hausdorff.

## Proof

Necessity follows by restricting to the inner copy. Conversely, an outer
singleton and its complement separate that point from every other point.
For two distinct inner points take the preimages of disjoint open
neighbourhoods of their projections. $\blacksquare$
