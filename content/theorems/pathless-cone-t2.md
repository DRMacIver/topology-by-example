---
name: Uniform cones with lexicographic height preserve the Hausdorff property
kind: transfer
operator: pathless-cone
rule: all-implies
property: t2
lean: instance
status: lean
---
## Statement

The uniform cone with lexicographic height over a Hausdorff space is Hausdorff.

## Proof

Two points in the positive cylinder have disjoint neighbourhoods there, which
are also open in the cone. To separate the apex from a point of height $t>0_K$,
choose $0_K<a<t$. The inverse images under height of $[0_K,a)$ and $(a,1_K]$
are disjoint open neighbourhoods of the two points. $\blacksquare$
